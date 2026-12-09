# Backend FCM Push Notification Service — Implementation Plan

> [!TIP]
> **Prompt for Backend AI Assistant:**
> "Read this `BACKEND_FCM_NOTIFICATION_PLAN.md` and **first analyze our existing backend codebase** (framework, MSSQL/ORM setup, auth middleware, RBAC `inbox.view` permission check, and WhatsApp inbound webhook handler). Then implement the `user_device_tokens` migration, `/api/v1/devices/register` & `/unregister` routes, and the enterprise FCM sender service matching our existing codebase conventions and patterns—do not break existing webhook or auth flows."

## Goal
Enable WhatsApp-style push notifications and launcher icon unread badge counts on mobile (`Android` & `iOS`) even when the app is **terminated/closed**, by registering device FCM tokens and dispatching FCM pushes asynchronously from the WhatsApp inbound webhook.

---

## 1. Database Schema (`user_device_tokens`)
Create a tenant-scoped table to store each user's active FCM device tokens:

```sql
CREATE TABLE user_device_tokens (
  id INT IDENTITY(1,1) PRIMARY KEY,
  tenant_id INT NOT NULL,
  user_id INT NOT NULL,
  fcm_token NVARCHAR(512) NOT NULL,
  platform NVARCHAR(20) NOT NULL, -- 'android' | 'ios'
  device_id NVARCHAR(128) NULL,
  created_at DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
  updated_at DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
  CONSTRAINT UQ_user_device_token UNIQUE (user_id, fcm_token)
);
CREATE INDEX IX_user_device_tokens_tenant_user ON user_device_tokens (tenant_id, user_id);
```

---

## 2. API Endpoints (`/api/v1/devices`)

### `POST /api/v1/devices/register` (Authenticated)
- **Request Body:**
  ```json
  {
    "token": "<fcm_token>",
    "platform": "android",
    "deviceId": "<optional_device_id>"
  }
  ```
- **Behavior:** Upsert `(tenant_id, user_id, fcm_token)` and update `updated_at`.
- **Response:** `{ "success": true, "message": "Device registered" }`

### `POST /api/v1/devices/unregister` (Authenticated)
- **Request Body:**
  ```json
  {
    "token": "<fcm_token>"
  }
  ```
- **Behavior:** Delete the matching `(user_id, fcm_token)` row (called on mobile Sign Out).
- **Response:** `{ "success": true, "message": "Device unregistered" }`

---

## 3. Firebase Admin SDK Setup
- Install `firebase-admin`.
- Load service account JSON from environment variables (`FIREBASE_PROJECT_ID`, `FIREBASE_CLIENT_EMAIL`, `FIREBASE_PRIVATE_KEY`) and initialize once at server startup.

---

## 4. Enterprise FCM Sender Service
When an **inbound WhatsApp message** is saved in the webhook handler:
1. **Dispatch asynchronously** via a background queue/worker (never block the Meta webhook `200 OK` response).
2. **Permission-aware targeting:**
   - If `conversation.assigned_to` is set → target that user (verify user is `active` and holds `inbox.view`).
   - If unassigned → target active users in `tenant_id` who hold `inbox.view`.
3. **Compute `unread_count`:** Query each target user's current total unread count across open conversations.
4. **Chunking & Grouping:**
   - Batch tokens in chunks of **500** (FCM `sendEachForMulticast` limit).
   - Set `android.notification.tag = "conv_<conversationId>"` and `apns.headers["apns-collapse-id"] = "conv_<conversationId>"` so notifications from the same chat group cleanly like WhatsApp.
   - Send:
     ```js
     await admin.messaging().sendEachForMulticast({
       tokens: chunk,
       notification: {
         title: contactName,
         body: messagePreview,
       },
       data: {
         type: 'whatsapp_message',
         conversation_id: String(conversationId),
         message_id: String(messageId),
         contact_name: contactName,
         message_body: messagePreview,
         unread_count: String(unreadCount),
       },
       android: {
         priority: 'high',
         collapseKey: `conv_${conversationId}`,
         notification: {
           channelId: 'whatsapp_messages',
           tag: `conv_${conversationId}`,
         },
       },
       apns: {
         headers: {
           'apns-collapse-id': `conv_${conversationId}`,
         },
         payload: {
           aps: {
             badge: unreadCount,
             sound: 'default',
             'mutable-content': 1,
           },
         },
       },
     });
     ```
5. **Retry & Stale Token Cleanup:**
   - Delete tokens returning `messaging/registration-token-not-registered` or `messaging/invalid-registration-token`.
   - Retry transient `messaging/internal-error` or `messaging/server-unavailable` with exponential backoff (max 3 attempts).
6. **Security & Observability:**
   - Rate-limit `POST /api/v1/devices/register` per user/IP.
   - Log only masked token prefixes + `tenant_id` + `conversation_id` + success/failure counts.

---

## 5. Verification Checklist
- [ ] `POST /api/v1/devices/register` upserts token for authenticated user.
- [ ] `POST /api/v1/devices/unregister` removes token on logout.
- [ ] Inbound WhatsApp webhook triggers FCM push asynchronously with `conversation_id` and `unread_count`.
- [ ] Invalid/expired FCM tokens are automatically deleted.
