# CRM → Activities Module Report (`crm_activities_MODULE_REPORT.md`)

**Production URL:** `https://bulkchat360.akilamtechnologynexus.com/crm/activities`  
**App Version Inspected:** BulkChat `v1.20.1`  
**Mode:** Strictly **READ-ONLY** (zero mutations).  
**Screenshots:**
- [activities_tasks.png](reference/screenshots/activities_tasks.png)
- [activities_meetings.png](reference/screenshots/activities_meetings.png)
- [activities_calls.png](reference/screenshots/activities_calls.png)

---

## 1. Exact API Contracts & Filters

### Tab 1 — `Tasks`
- **Summary API (`GET /api/v1/crm/activities/tasks/summary`):**
  ```json
  { "total": 0, "today": 0, "upcoming": 0, "overdue": 0, "completed": 0, "this_week": 0, "this_month": 0 }
  ```
  - **5 KPI Cards:** `Total tasks`, `Due today`, `Upcoming`, `Overdue`, `Completed`.
  - **`Pending summary` Section:** 4 metric chips/buttons — **`Today`**, **`This week`**, **`This month`**, **`Overdue`**.
- **List API (`GET /api/v1/crm/activities/tasks`):**
  - Query params: `{ view, page, limit: 20, type?, q?, assignee_id? }`
  - `view`: `all` | `today` | `upcoming` | `overdue` | `completed`
  - **`type` (`All types`):** `""` (`All types`), `follow_up` (`Follow-up`), `call` (`Call`), `meeting` (`Meeting`), `demo` (`Demo`), `site_visit` (`Site visit`), `document` (`Document`), `other` (`Other`)
  - **`assignee_id` (`All owners`):** `""` (`All owners`), `me` (`Me`), `unassigned` (`Unassigned`), plus team user IDs.
- **Create / Edit Modal (`Schedule a task` / `Edit task`):** `Title` (required, max 200), `Type`, `Priority`, `Due`, `Deal` (disabled in Edit), `Assigned to`, `Description` (max 2000).
- **Endpoints:** `POST /api/v1/crm/activities/tasks`, `PATCH /api/v1/crm/activities/tasks/:id`.

### Tab 2 — `Meetings` (`?tab=meetings`)
- Sub-tabs: `Upcoming (60 days)`, `Past (60 days)`.
- Modal (`Book a meeting`): `TITLE`, `STARTS`, `DURATION` (`15`/`30`/`45`/`60`/`90`), `CUSTOMER'S TIMEZONE`, `NOTES (optional)`.
- Endpoints: `GET`/`POST /api/v1/appointments`, `PATCH /api/v1/appointments/:id`, `DELETE /api/v1/appointments/:id` (`{ reason }`).

### Tab 3 — `Calls` (`?tab=calls`)
- **List API (`GET /api/v1/crm/activities/calls`):**
  - Query params: `{ kind, page, limit: 20, direction?, q? }`
  - **`kind` (`Call source`):** `all` (`All calls`), `whatsapp` (`WhatsApp calls`), `logged` (`Logged calls`)
  - **`direction` (`Direction`):** `""` (`Both directions`), `inbound` (`Inbound`), `outbound` (`Outbound`)
  - `q`: search string (`Search contact, number or deal…`)
- **Row link:** Linked deal opens `/crm/deals/:lead_id`.
- **Log Call Modal (`POST /api/v1/crm/activities/calls`):** `Deal` (required), `Direction`, `Outcome` (`connected`/`no_answer`/`busy`/`voicemail`/`wrong_number`), `Duration (minutes)` (shown when `connected`), `Notes` (max 4000).

## 2. Permissions
- `crm.view`, `lead.view`, `lead.edit`, `appointment.view`, `appointment.create`, `appointment.cancel`, `call.view`.

## 3. Flutter Gap Analysis (`lib/features/crm/activities/`)
| Feature | Admin Panel | Existing Flutter | Missing/Bug | Required Work |
|---|---|---|---|---|
| **Pending summary** | `Today`, `This week`, `This month`, `Overdue` | **MISSING** (`this_week`, `this_month` not rendered) | Missing summary section UI & fields in model | Parse `this_week` / `this_month` & render `Pending summary` card |
| **Tasks filters (`All types`, `All owners`)** | `type` + `assignee_id` dropdowns | **MISSING** from UI | No filter sheet/chips for Task type or Owner | Add Tasks filter bottom sheet (`Reset`/`Apply`, 48px buttons, badge count) |
| **Calls filter Bottom Sheet** | Top filter icon opening bottom sheet with `Call source` (`kind`) & `Direction` | Currently inline chips only | User specifically requested **filter icon → Modal Bottom Sheet** with Reset/Apply + active badge | Add top filter icon & `CrmCallsFilterSheet` reusing shared sheet widgets |
| **Calls → Deal link** | Opens `/crm/deals/:id` | **Implemented** | — | Keep working |

## 4. Current Non-Generated Line Counts
- `crm_activity_modals.dart`: 613
- `crm_activities_tabs.dart`: 512
- `crm_activities_screen.dart`: 218
- `crm_activities_controller.dart`: 205
- `crm_activity_model.dart`: 173
- `crm_activities_repository.dart`: 172
- `crm_activity_params.dart`: 95
- `crm_activities_controller_state.dart`: 36
