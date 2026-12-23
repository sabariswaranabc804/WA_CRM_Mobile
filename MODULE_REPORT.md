# CRM → Leads Module Report (Read-Only Inspection)

**Source:** Production Admin Panel — `https://bulkchat360.akilamtechnologynexus.com/crm/leads`  
**Tenant / User Observed:** `Akilam-Technology` — `Social Team` (`ADMIN`, BulkChat `v1.20.0`)  
**Inspection Date:** 2026-12-23  
**Mode:** Strictly **READ-ONLY** (no Save, Create, Submit, Update, or Delete actions were executed; all modals/drawers were closed via Cancel/Close).  
**Viewport Observed:** `1278×810` (`devicePixelRatio: 2`)

---

## 1. Screen Layout & UI

### Screenshots
- **Main Leads List Page:** [leads_list.png](reference/screenshots/leads_list.png)
- **Create Lead Modal (empty):** [leads_create_modal.png](reference/screenshots/leads_create_modal.png)
- **Lead Details Slide-over Drawer (`L-1`):** [leads_detail_drawer.png](reference/screenshots/leads_detail_drawer.png)

*(Native HTML `<select>` popup menus cannot be captured in screenshot buffers; every option value and label is documented verbatim below.)*

---

### Navigation
- Sidebar section: **CRM** (expanded when on `/crm/leads`)
  1. `CRM dashboard` (`/crm/dashboard`)
  2. **`Leads`** (`/crm/leads`)
  3. `Deals` (`/crm/deals`)
  4. `Ads` (`/crm/ads`)
  5. `Pipelines` (`/crm/pipelines`)
  6. `Activities` (`/crm/activities`)
  7. `Documents` (`/crm/documents`)
  8. `CRM reports` (`/crm/reports`)
  9. `CRM setup` (`/settings/crm`)
- Note: Hard reloading `/crm/leads` in the browser lands on `/dashboard` (SPA client-side routing). Navigating via sidebar opens `/crm/leads`.

---

### Header, Breadcrumb & Primary Action Buttons
- **Breadcrumb / Eyebrow:** `CRM`
- **Page Title (H1):** `Leads`
- **Subtitle:** `New enquiries to qualify. Convert the good ones into deals.`
- **Top-right Action Buttons (both enabled):**
  - `Import` (not clicked during read-only inspection)
  - `Create lead` (opens the Create lead modal)
- **Global Top Bar Controls:** `Toggle sidebar`, tenant badge `Akilam-Technology`, `Switch to dark mode`, `Refresh page data`, `Notifications` menu, `S Social Team` profile menu.

---

### KPI / Summary Cards (6 Cards)
| # | Label | Observed Value | Subtext |
|---|---|---|---|
| 1 | **Total leads** | `1` | `1 new this month` |
| 2 | **New** | `0` | — |
| 3 | **Qualified** | `0` | — |
| 4 | **Converted** | `1` | `1 this month` |
| 5 | **Won** | `0` | `Deals from leads` |
| 6 | **Lost** | `0` | `Deals from leads` |

---

### Status Tabs (6 Tabs with Live Counts)
1. `All leads(1)` *(default active)*
2. `New(0)`
3. `Contacted(0)`
4. `Qualified(0)`
5. `Unqualified(0)`
6. `Converted(1)`

---

### Search, Filters & Sort Controls

1. **Search Input** (`input[type="text"]`, `aria-label="Search leads"`)
   - Placeholder: `Search name, phone, email, company…`
2. **Source Filter** (`select`, `aria-label="Source"`, default `""` → `All sources`)
   - `""` → `All sources`
   - `whatsapp` → `WhatsApp`
   - `website_form` → `Website form`
   - `facebook_ads` → `Facebook ads`
   - `instagram` → `Instagram`
   - `google_ads` → `Google ads`
   - `referral` → `Referral`
   - `campaign` → `Campaign`
   - `walk_in` → `Walk-in`
   - `phone` → `Phone`
   - `email` → `Email`
   - `event` → `Event`
   - `import` → `Import`
   - `manual` → `Manual`
   - `other` → `Other`
   - `chatbot` → `Chatbot`
   - `ctwa_ad` → `WhatsApp ad`
3. **Owner Filter** (`select`, `aria-label="Owner"`, default `""` → `All owners`)
   - `""` → `All owners`
   - `me` → `Me`
   - `unassigned` → `Unassigned`
   - `7` → `Social Team`
   - `10` → `emp-vimal`
   - `10020` → `sp`
   - `10025` → `kirush`
   - `10027` → `sabari`
   - `10034` → `ajinkya`
4. **Sort Dropdown** (`select`, `aria-label="Sort"`, default `created_at` → `Newest first`)
   - `created_at` → `Newest first`
   - `score` → `Highest score`
   - `next_follow_up` → `Next follow-up`
   - `value` → `Highest value`
   - `name` → `Name A–Z`

---

### Leads Table Columns & Row Format
| # | Column Header | Display Format / Example |
|---|---|---|
| 1 | `Lead` | Monospace small gray reference ID (`L-1`) |
| 2 | `Name` | Medium weight text (`Pugazh S`) |
| 3 | `Phone` | Raw phone string (`+919786172510`) |
| 4 | `Company` | Value or em-dash (`—`) when `null` |
| 5 | `Source` | Label text (`Manual`) |
| 6 | `Status` | Rounded pill badge (`Converted`, bg `#F3F4F6` / dark `bg-gray-800`, text `#374151` / dark `text-gray-300`, `text-xs`) |
| 7 | `Owner` | Owner display name (`Social Team`) |
| 8 | `Created` | Formatted local timestamp (`18 Dec, 10:30 pm`) |

- **Row actions:** No inline row action buttons or menus; clicking anywhere on the row opens the **Lead details** slide-over drawer.
- **Pagination:** Not rendered when `total <= 20` (default `limit=20`).
- **Empty state** (observed on `New(0)` tab): `No leads match these filters.`

---

### Modals & Drawers

#### A. "Create lead" Modal (`role="dialog"`, H2: `Create lead`)
| Label | Control | `id` | Required | Default / Placeholder | Options / Notes |
|---|---|---|---|---|---|
| `Contact` | `input[type="text"]` | — | No | `Search existing contacts by name or phone…` | Helper: `Optional. Or type the details below for someone new.` |
| `Name` | `input[type="text"]` | `name` | **Yes** | — | Auto-focused on open |
| `Company` | `input[type="text"]` | `company` | No | — | |
| `PHONE` | Country selector (`IN +91`) + `input[type="tel"]` | — | No | `+91 98765 43210` | Country code picker listbox |
| `Email` | `input[type="email"]` | `email` | No | — | |
| `Industry` | `input[type="text"]` | `industry` | No | — | |
| `Location` | `input[type="text"]` | `location` | No | — | |
| `Source` | `select` | `source` | No | `manual` (`Manual`) | Same 16 sources (no `All sources`) |
| `Status` | `select` | `status` | No | `new` (`New`) | `new`, `contacted`, `qualified`, `unqualified` |
| `Score (0–100)` | `input[type="number"]` | `score-(0–100)` | No | `0` | `min="0"`, `max="100"`, `step="1"` |
| `Estimated value (₹)` | `input[type="text"]` | `estimated-value-(₹)` | No | `0` | API stores integer paise (`estimated_value_paise`) |
| `Next follow-up` | `input[type="datetime-local"]` | `next-follow-up` | No | — | Native local datetime input |
| `Owner` | `select` | `owner` | No | `7` (`Social Team` / current user) | `""` (`Unassigned`) + active team members |
| `Notes` | `textarea` | `notes` | No | — | Multiline |

- **Buttons:** `Cancel` (`type="button"`), `Create lead` (`type="submit"`, enabled).

#### B. "Lead details" Slide-over Drawer (`role="dialog"`, H2: `Lead details`)
- **Top bar:** `Lead details` heading + Close button (`aria-label="Close"`).
- **Identity header:** Avatar initials (`PS`), Name (`Pugazh S`), Reference (`L-1`), Status badge (`Converted`), quick action links `Call` (`tel:+919786172510`) and `Open WhatsApp` (`https://wa.me/919786172510`).
- **Conversion banner** (shown when converted): `Converted 18 Dec, 10:34 pm` + link `Open deal: Pugazh S · open` (`/crm/deals/2`).
- **`OVERVIEW` section:** `Phone`, `Email`, `Company`, `Industry`, `Location`, `Source`, `Owner`, `Created` (em-dash `—` for null values).
- **`LEAD SCORE` section:** Gauge (`Lead score 0 of 100`), label (`Low potential` / `Score out of 100`).
- **`NEXT FOLLOW-UP` section:** `None scheduled` (when null).
- **`Documents` section:** `Upload` button + empty state `No documents yet.`.
- **Footer button:** Visual text `Edit notes` (on converted lead), `aria-label="Edit lead"`.

#### C. "Edit L-1" Modal (`role="dialog"`, H2: `Edit L-1`)
- Same form fields as **Create lead** with these differences:
  - Heading is `Edit <reference>` (e.g., `Edit L-1`).
  - **No `Contact` search picker** field.
  - Submit button label is `Save`.
  - On converted leads, `Status` dropdown still only lists `New`, `Contacted`, `Qualified`, `Unqualified` (`converted` is not a selectable option, so the select displays `New` as fallback).
- **Buttons:** `Cancel`, `Save`.

---

## 2. Network APIs

**Auth Mechanism:** Cookie-based auth (`accessToken` HttpOnly cookie + `x-csrf-token: <REDACTED>` header). No `Authorization: Bearer` header was observed in browser Fetch/XHR calls.

### 2.1 List Leads
- **Endpoint:** `GET /api/v1/crm/leads`
- **Query Params observed:**
  - Initial load: `?page=1&limit=20&sort=created_at`
  - Status tab (`New`): `?page=1&limit=20&sort=created_at&status=new`
  - Source filter (`Manual`): `?page=1&limit=20&sort=created_at&source=manual`
  - Owner filter (`Me`): `?page=1&limit=20&sort=created_at&source=manual&owner_id=me`
  - Sort (`Name A–Z`): `?page=1&limit=20&sort=name&source=manual&owner_id=me`
- **Auth:** Cookie + `x-csrf-token: <REDACTED>`
- **Status:** `200 OK`
- **Exact Response JSON:**
```json
{
  "success": true,
  "data": {
    "items": [
      {
        "id": "1",
        "tenant_id": "5",
        "name": "Pugazh S",
        "phone": "+919786172510",
        "email": null,
        "company": null,
        "industry": null,
        "location": null,
        "source": "manual",
        "source_detail": null,
        "status": "converted",
        "score": 0,
        "owner_id": "7",
        "contact_id": "26014",
        "estimated_value_paise": 0,
        "next_follow_up_at": null,
        "notes": null,
        "unqualified_reason": null,
        "converted_deal_id": "2",
        "converted_at": "2026-12-18T17:04:18.930Z",
        "converted_by": "7",
        "created_by": "7",
        "created_at": "2026-12-18T17:00:02.406Z",
        "updated_at": "2026-12-18T17:04:18.930Z",
        "conversation_id": null,
        "channel_account_id": null,
        "attributes": null,
        "owner_name": "Social Team",
        "created_by_name": "Social Team",
        "deal_title": "Pugazh S",
        "deal_status": "open",
        "reference": "L-1",
        "field_access": {
          "reveal": "none",
          "revealed": false,
          "phone": "full",
          "email": "full"
        }
      }
    ],
    "total": 1,
    "page": 1,
    "limit": 20
  }
}
```

### 2.2 Lead KPI / Stats
- **Endpoint:** `GET /api/v1/crm/leads/stats`
- **Auth:** Cookie + `x-csrf-token: <REDACTED>`
- **Status:** `200 OK`
- **Exact Response JSON:**
```json
{
  "success": true,
  "data": {
    "total": 1,
    "by_status": {
      "new": 0,
      "contacted": 0,
      "qualified": 0,
      "unqualified": 0,
      "converted": 1
    },
    "won": 0,
    "lost": 0,
    "created_this_month": 1,
    "created_last_month": 0,
    "converted_this_month": 1,
    "converted_last_month": 0
  }
}
```

### 2.3 CRM Settings (Dropdown Metadata)
- **Endpoint:** `GET /api/v1/crm/settings`
- **Auth:** Cookie + `x-csrf-token: <REDACTED>`
- **Status:** `200 OK`
- **Response keys under `data`:**
  - `lead_sources`: 16 items (`{ key, label, active, built_in }`)
  - `lead_status_labels`: `{ new, contacted, qualified, unqualified }`
  - `lost_reasons`: `["Price too high", "Chose a competitor", "No budget", "No response", "Not a fit", "Timing — not now", "Other"]`
  - `unqualified_reasons`: `["No budget", "Wrong fit", "Not reachable", "Duplicate", "Spam", "Other"]`
  - `document_categories`: 9 items (`contract`, `proposal`, `quotation`, `invoice`, `agreement`, `brochure`, `kyc`, `document`, `other`)
  - `enquiry_routing`: `{ "chatbot": "deal", "ads": "deal" }`

### 2.4 Team Users (Owner Filter & Assignment Dropdown)
- **Endpoint:** `GET /api/v1/users`
- **Auth:** Cookie + `x-csrf-token: <REDACTED>`
- **Status:** `304 Not Modified` (cached)
- **Response shape:**
```json
{
  "success": true,
  "data": {
    "users": [
      {
        "id": "7",
        "name": "Social Team",
        "email": "<REDACTED>",
        "phone": null,
        "status": "active",
        "roles": ["admin"],
        "role_labels": ["Admin"],
        "last_login_at": "<ISO_TIMESTAMP>",
        "created_at": "<ISO_TIMESTAMP>",
        "permission_count": 100,
        "override_count": 0
      }
    ]
  }
}
```

### 2.5 Lead Detail (on Row Click)
- **Endpoint:** `GET /api/v1/crm/leads/1`
- **Auth:** Cookie + `x-csrf-token: <REDACTED>`
- **Status:** `200 OK`
- **Response JSON:** Same object structure as a list item in `GET /api/v1/crm/leads`, **plus** `"duplicates": []`.

### 2.6 Related Lead Documents (on Row Click)
- **Endpoint:** `GET /api/v1/crm/documents?related_type=lead&related_id=1&limit=50`
- **Auth:** Cookie + `x-csrf-token: <REDACTED>`
- **Status:** `200 OK`
- **Exact Response JSON:**
```json
{
  "success": true,
  "data": {
    "items": [],
    "total": 0,
    "page": 1,
    "limit": 50
  }
}
```

### 2.7 Background Polling Observed
- `GET /api/v1/conversations/unread-count` → `200 OK`

---

## 3. User Flows & Validations

1. **Initial Page Load:**
   - Fires `GET /crm/leads?page=1&limit=20&sort=created_at`, `GET /crm/leads/stats`, `GET /crm/settings`, and `GET /users`.
   - Renders 6 KPI cards, 6 status tabs with live counts, search/filter/sort bar, and leads table.
2. **Status Tabs (`All leads`, `New`, `Contacted`, `Qualified`, `Unqualified`, `Converted`):**
   - Clicking a tab immediately re-fetches `GET /crm/leads` with `status=<value>` (omitted for `All leads`).
   - Empty result renders `No leads match these filters.`.
3. **Source / Owner / Sort Dropdowns:**
   - Each change combines cleanly with active filters (`source`, `owner_id`, `sort`) and re-fetches `GET /crm/leads?page=1&limit=20&...`.
4. **Pagination:**
   - Uses `page` and `limit` query params (`limit=20` default). Pagination controls are hidden when `total <= limit`.
5. **Create Lead Modal (opened, not submitted):**
   - Only `Name` has HTML `required` validation.
   - `Name` is auto-focused.
   - Optional `Contact` search input allows linking an existing contact instead of typing manually.
   - `PHONE` uses a country code selector defaulting to `IN +91`.
   - `Score (0–100)` enforces `min=0`, `max=100`, `step=1`.
   - `Estimated value (₹)` accepts rupee display text and maps to integer `estimated_value_paise` server-side.
   - `Owner` defaults to the currently logged-in user (`Social Team`, ID `7`).
   - Closing with `Cancel` discards input without making any API request.
6. **Lead Details Slide-over Drawer (opened via row click):**
   - Fetches `GET /crm/leads/:id` and `GET /crm/documents?related_type=lead&related_id=:id&limit=50`.
   - Displays `Call` (`tel:`) and `Open WhatsApp` (`wa.me`) quick links.
   - For converted leads, displays conversion timestamp and direct link to the created deal (`/crm/deals/2`).
   - Includes a `Documents` section with an `Upload` button (not clicked).
   - Footer action button is labeled `Edit notes` (`aria-label="Edit lead"`).
7. **Edit Lead Modal (opened via `Edit notes`, not submitted):**
   - Heading changes to `Edit L-1`, `Contact` picker is hidden, submit button reads `Save`.
   - Closing with `Cancel` makes no mutating request.
   - **Observed quirk:** For a converted lead, `converted` is not present in the `Status` dropdown options (`new`, `contacted`, `qualified`, `unqualified`), so the select visually falls back to `New`.
