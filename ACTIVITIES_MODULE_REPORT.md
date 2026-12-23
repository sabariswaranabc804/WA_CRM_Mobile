# CRM → Activities Module Report (Deep Read-Only Inspection)

**URL inspected:** `https://bulkchat360.akilamtechnologynexus.com/crm/activities`  
**Tenant / User Observed:** `Akilam-Technology` — `Social Team` (`ADMIN`, BulkChat `v1.20.0`)  
**Inspection Date:** 2026-12-23  
**Mode:** Strictly **READ-ONLY** (zero mutations; JS bundle inspected for exact payloads).

---

## 1. Screenshots
- **Tasks tab:** [activities_tasks.png](reference/screenshots/activities_tasks.png)
- **Meetings tab:** [activities_meetings.png](reference/screenshots/activities_meetings.png)
- **Calls tab:** [activities_calls.png](reference/screenshots/activities_calls.png)

---

## 2. Tabs, KPIs & Filters
- **Top-level Tabs:** `Tasks`, `Meetings` (`?tab=meetings`), `Calls` (`?tab=calls`)
- **Tasks Tab:**
  - 5 KPI Cards: `Total tasks`, `Due today`, `Upcoming`, `Overdue`, `Completed` (+ `this_week`, `this_month`)
  - Sub-tabs (`view`): `All`, `Today`, `Upcoming`, `Overdue`, `Completed`
  - Filters: Search, Task type (`follow_up`, `call`, `meeting`, `demo`, `site_visit`, `document`, `other`), Owner (`me`, `unassigned`, + users)
  - Button: `Schedule task`
- **Meetings Tab:**
  - Sub-tabs: `Upcoming (60 days)`, `Past (60 days)`
  - Button: `Book meeting`
- **Calls Tab:**
  - Filters: Search, Call source (`kind`: `all`, `whatsapp`, `logged`), Direction (`inbound`, `outbound`)
  - Button: `Log call`

---

## 3. Exact APIs & Payloads (Auth Redacted)
- `GET /api/v1/crm/activities/tasks?view=all&page=1&limit=20&type=&assigned_to=&q=`
- `GET /api/v1/crm/activities/tasks/summary` → `{ total, today, upcoming, overdue, completed, this_week, this_month }`
- `POST /api/v1/crm/activities/tasks` → `{ title, description, type, priority, due_at, assigned_to, lead_id }`
- `PATCH /api/v1/crm/activities/tasks/:id` → `{ title, description, type, priority, due_at, assigned_to }` / `{ status: "completed" }`
- `GET /api/v1/appointments?from=<ISO>&to=<ISO>`
- `POST /api/v1/appointments` → `{ lead_id, contact_id, conversation_id, title, description, starts_at, duration_minutes, invitee_timezone, conference: "auto" }`
- `DELETE /api/v1/appointments/:id` → `{ reason }`
- `GET /api/v1/crm/activities/calls?kind=all&page=1&limit=20&direction=&q=`
- `POST /api/v1/crm/activities/calls` → `{ lead_id, direction, outcome, duration_minutes, notes }`
