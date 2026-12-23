# CRM → Deals Module Report (Read-Only Inspection)

**URLs inspected:**
- Main Deals page: `https://bulkchat360.akilamtechnologynexus.com/crm/deals`
- Deal Detail page: `https://bulkchat360.akilamtechnologynexus.com/crm/deals/2`

**Tenant / User Observed:** `Akilam-Technology` — `Social Team` (`ADMIN`, BulkChat `v1.20.0`)  
**Inspection Date:** 2026-12-23  
**Mode:** Strictly **READ-ONLY** (no mutations; modal closed via Cancel).  
**Viewport Observed:** `1278×810` (`devicePixelRatio: 2`)

> **Important API Note:** On the backend, **Deals** uses `/api/v1/leads/*` (legacy route naming), while the **Leads** intake module uses `/api/v1/crm/leads/*`.

---

## 1. Screenshots
- **Board / Card View:** [deals_board.png](reference/screenshots/deals_board.png)
- **Table View:** [deals_table.png](reference/screenshots/deals_table.png)
- **New Deal Modal (empty):** [deals_create_modal.png](reference/screenshots/deals_create_modal.png)
- **Deal Detail Page (`/crm/deals/2`):** [deals_detail.png](reference/screenshots/deals_detail.png)

---

## 2. Main Deals Screen (`/crm/deals`)

### Header, Controls & KPI Cards
- **Page Title (H1):** `Deals`
- **Subtitle:** `Every enquiry from first message to closed deal.`
- **Header Controls:** Pipeline selector (`finance` [default, `10009`], `Generic sales` [`1`]), `Import` button (not clicked), `New deal` button.
- **4 KPI Cards:**
  1. `1` — `Open leads`
  2. `0` — `Won this month`
  3. `₹5,000` — `Value in play`
  4. `0` — `Overdue follow-ups`

### Filter Bar & View Switcher
- **Search:** `Search by name, phone or title…`
- **Status:**
  - Card View: `all` (`All stages`), `won` (`Won only`), `lost` (`Lost only`)
  - Table View: `open` (`Open`), `won` (`Won`), `lost` (`Lost`), `all` (`All statuses`)
- **Owner:** `all` (`All owners`), `me` (`Assigned to me`), `unassigned` (`Unassigned`), + team users (`10`, `10020`, `10025`, `10027`)
- **Source:** `all` (`All sources`), `whatsapp_inbound` (`WhatsApp`), `whatsapp_flow` (`WhatsApp form`), `chatbot` (`Chatbot`), `campaign_reply` (`Campaign reply`), `manual` (`Manual`), `import` (`Import`), `api` (`API`), `automation` (`Automation`)
- **Priority:** `all` (`Any priority`), `low` (`Low`), `medium` (`Medium`), `high` (`High`)
- **View Switcher:** `Card View` (Kanban, default), `Table View`

### A. Card View (Kanban Board)
Columns for `finance` pipeline:
1. `NEW LEAD` (`Add a lead to New lead`, `1 leads · ₹5,000 · SLA 1h`) — Card: `Pugazh S`, `₹5,000`, `Converted lead`, `K` (`kirush`), `919786172510`, `3d`
2. `CONTACTED` (`0 leads · SLA 24h`)
3. `ELIGIBILITY / KYC` (`0 leads · SLA 48h`)
4. `DOCUMENTS COLLECTED` (`0 leads · SLA 72h`)
5. `PROPOSAL / SANCTION` (`0 leads · SLA 72h`)
6. `DISBURSED / ISSUED` (won stage, `0 leads`)
7. `REJECTED` (lost stage, `0 leads`)

### B. Table View
- **Columns:** Checkbox, `LEAD`, `STAGE`, `OWNER`, `VALUE`, `SOURCE`, `NEXT ACTION`, `AGE`
- **Pagination:** `Showing 1 to 1 of 1 entries`, `Per page:` (`5`, `10`, `15`, `20`, `50`, `100`), `Previous Page`, `Page 1 of 1`, `Next Page`

---

## 3. "New deal" Modal (Heading: `New lead`)
- **CONTACT:** Contact search picker (`Search existing contacts by name or phone…`), `Name`, `Email`, `PHONE` (country selector default `IN +91`)
- **DEAL:** `Lead title`, `Pipeline` (default `10009`), `Stage` (default `First stage`), `Value (₹)`, `Priority` (`low`/`medium`/`high`, default `medium`), `Source` (same 8 options, default `manual`), `Expected close` (`date`), `Owner` (`Unassigned — let rules decide` + team users)
- **FINANCE & INSURANCE DETAILS** *(dynamic for `finance` pipeline)*: `Product` (`Home loan`, `Personal loan`, `Business loan`, `Life insurance`, `Health insurance`, `Investment`), `Amount`, `Tenure`, `Employment type` (`Salaried`, `Self-employed`, `Business owner`)
- **Buttons:** `Cancel`, `Create lead`

---

## 4. Deal Detail Page (`/crm/deals/2`)
- **Header:** `Back to deals`, Title `Pugazh S`, Action buttons `Edit`, `Assign`, `Won`, `Lost`
- **Left Column:**
  1. **Contact Card:** Avatar, Name, `Contact #26014`, `Call`, phone link, conversation status (`No conversation linked to this lead yet.`)
  2. **`FINANCE & INSURANCE DETAILS`:** `Product`, `Amount`, `Tenure`, `Employment type`
  3. **Horizontal Stage Stepper:** Open stages with probability & SLA (`New lead 10%` → `Proposal / sanction 85%`)
  4. **Activity Logger:** `Note` / `Call` / `Meeting`, textarea, `Log note` button
  5. **`TIMELINE`:** Chronological list (`assignment`, `stage_change`, `system`)
- **Right Column:**
  1. **`DEAL` Summary Grid:** `Value`, `Stage`, `Probability`, `Owner`, `Pipeline`, `Source`, `Priority`, `Expected close`, `Next action`, `In stage since`, `Created`
  2. **`Meetings`:** `Book` button + empty state
  3. **`TASKS`:** `Add task` button + empty state
  4. **`Documents`:** `Upload` button + empty state

---

## 5. Network APIs (Auth Redacted)

Auth: Cookie-based (`accessToken` `<REDACTED>` + `x-csrf-token` `<REDACTED>`).

### Main Deals Load (`/crm/deals`)
1. `GET /api/v1/leads/workload` → `200 OK`
   ```json
   {
     "success": true,
     "data": [
       { "user_id": "10", "name": "emp-vimal", "open_lead_count": 0, "assigned_today_count": 0 },
       { "user_id": "10025", "name": "kirush", "open_lead_count": 1, "assigned_today_count": 0 }
     ]
   }
   ```
2. `GET /api/v1/leads/board?pipeline_id=10009` → `200 OK`
   - `{ success: true, data: { pipeline: {...}, columns: [{ stage: {...}, count, value_paise, leads: [...], has_more }] } }`
3. `GET /api/v1/leads/stats?pipeline_id=10009` → `200 OK`
   ```json
   {
     "success": true,
     "data": {
       "open_count": 1,
       "won_count_this_month": 0,
       "lost_count_this_month": 0,
       "open_value_paise": 500000,
       "overdue_count": 0,
       "conversion_rate": 0,
       "avg_cycle_days": 0,
       "by_owner": [
         { "owner_id": "10025", "owner_name": "kirush", "open_count": 1, "won_count": 0, "open_value_paise": 500000 }
       ]
     }
   }
   ```
4. **Table View:** `GET /api/v1/leads?pipeline_id=10009&limit=200&status=open` → `200 OK`

### Deal Detail (`/crm/deals/2`)
5. `GET /api/v1/leads/2` → `200 OK`
6. `GET /api/v1/leads/2/activities` → `200 OK`
7. `GET /api/v1/leads/2/tasks` → `200 OK`
8. `GET /api/v1/appointments?lead_id=2` → `200 OK`
9. `GET /api/v1/calling/permissions/26014` → `200 OK`
10. `GET /api/v1/crm/documents?related_type=deal&related_id=2&limit=50` → `200 OK`
11. `GET /api/v1/integrations` → `304 Not Modified`
