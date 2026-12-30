# CRM → Deals Module Report (`crm_deals_MODULE_REPORT.md`)

**Production URLs:** `https://bulkchat360.akilamtechnologynexus.com/crm/deals` & `/crm/deals/2`  
**App Version Inspected:** BulkChat `v1.20.1`  
**Mode:** Strictly **READ-ONLY** (zero mutations).  
**Screenshots:**
- [deals_board.png](reference/screenshots/deals_board.png)
- [deals_table.png](reference/screenshots/deals_table.png)
- [deals_create_modal.png](reference/screenshots/deals_create_modal.png)
- [deals_detail.png](reference/screenshots/deals_detail.png)

---

## 1. Root Cause of Stage Transition Bug (`"At least one field to update"`)
**Confirmed directly from production `leadsApi` bundle:**
- **Production calls:** **`POST /api/v1/leads/:id/stage`** with body `{ stage_id: <stageId> }`.
- **Existing Flutter bug:** `CrmDealsRepository.updateDeal` calls **`PATCH /api/v1/leads/:id`** with `{ stage_id: <stageId> }`. Because `PATCH` does not accept `stage_id` as an editable body field, the backend strips it and returns **`"At least one field to update"`**.
- **Related dedicated endpoints in `leadsApi`:**
  - `POST /api/v1/leads/:id/stage` — move stage
  - `POST /api/v1/leads/:id/assign` — assign owner
  - `POST /api/v1/leads/:id/close` — mark Won/Lost
  - `POST /api/v1/leads/:id/reopen` — reopen closed deal
  - `PATCH /api/v1/leads/:id` — edit general fields (`title`, `value_paise`, `priority`, `source`, `expected_close_date`, `attributes`, etc.)

## 2. Deal Detail (`/crm/deals/2`) Layout & Fields
- **Header Actions:** `Edit`, `Assign`, `Won`, `Lost` (plus `DELETE /api/v1/leads/:id` in `leadsApi`).
- **Contact Card:** Avatar, name, `Contact #26014`, WhatsApp `Call` button (`GET /api/v1/calling/permissions/:contactId`), `tel:` link.
- **`FINANCE & INSURANCE DETAILS` (stored in `lead.attributes`):**
  - `product` (`Product`): `Home loan`, `Personal loan`, `Business loan`, `Life insurance`, `Health insurance`, `Investment`
  - `amount` (`Amount`): number
  - `tenure` (`Tenure`): text
  - `employment_type` (`Employment type`): `Salaried`, `Self-employed`, `Business owner`
- **Stage Stepper:** Horizontal open stages with `probability%` and `SLA`.
- **`DEAL` Summary Card:** `Value`, `Stage`, `Probability`, `Owner`, `Pipeline`, `Source`, `Priority`, `Expected close`, `Next action`, `In stage since`, `Created`.
- **`Meetings` Card:** **`Book`** button → `Book a meeting` modal (`TITLE` required, `STARTS` datetime required, `DURATION` `15`/`30`/`45`/`60`/`90`, `CUSTOMER'S TIMEZONE`, `NOTES` optional) → **`POST /api/v1/appointments`** (`{ lead_id, contact_id, conversation_id, title, description, starts_at, duration_minutes, invitee_timezone, conference: "auto" }`).
- **`TASKS` Card:** `Add task` (`POST /api/v1/leads/:id/tasks`, `PATCH /api/v1/leads/tasks/:taskId`).
- **`Documents` Card:** `Upload` button with **`Also show on the lead`** (`share_linked="true"`).
- **`TIMELINE` (`GET /api/v1/leads/:id/activities`):**
  - Exact object shape: `{ id, tenant_id, lead_id, type, body, metadata, created_by, created_at, created_by_name }`.
  - Observed `type` values: `stage_change`, `assignment`, `system`, `call`, `note`.

## 3. Permissions
- `lead.view`, `lead.create`, `lead.edit`, `lead.delete`, `lead.assign`, `appointment.view`, `appointment.create`, `crm_document.view`, `crm_document.upload`.

## 4. Flutter Gap Analysis (`lib/features/crm/deals/`)
| Feature | Admin Panel | Existing Flutter | Missing/Bug | Required Work |
|---|---|---|---|---|
| **Stage transition** | `POST /api/v1/leads/:id/stage` | Calls `PATCH /api/v1/leads/:id` | **BUG:** `"At least one field to update"` | Switch `moveStage` to `POST /api/v1/leads/:id/stage` (+ use `/assign` & `/close`) |
| **Meeting booking** | `Meetings` card + `Book` modal (`POST /api/v1/appointments`) | **MISSING** on Deal Detail | Missing UI + API fetch/create | Add `Meetings` card + `Book` reusing `CrmBookMeetingSheet` |
| **Finance & Insurance Details** | Dedicated section showing `product`, `amount`, `tenure`, `employment_type` | Generic `ADDITIONAL DETAILS` (only renders non-empty keys) | Missing structured section showing all 4 exact fields with `—` fallback | Render `FINANCE & INSURANCE DETAILS` card for finance/insurance pipelines |
| **Deal Timeline** | Structured event rows with icon, type, body, `created_by_name`, `created_at` | Basic text list; check `created_by_name` vs `userName` mapping | Verify `CrmDealActivity.fromJson` parses `created_by_name` | Add icon-coded timeline rows with exact user & timestamp |

## 5. Current Non-Generated Line Counts
- `crm_deal_detail_screen.dart`: 668
- `crm_deal_form_sheet.dart`: 655
- `crm_deals_screen.dart`: 629
- `crm_deals_filter_sheet.dart`: 332
- `crm_deal_model.dart`: 286
- `crm_deal_detail_sections.dart`: 279
- `crm_deals_controller.dart`: 192
- `crm_deals_repository.dart`: 172
- `crm_deal_params.dart`: 160
- `crm_deal_card.dart`: 144
- `crm_deal_detail_controller.dart`: 118
- `crm_deals_controller_state.dart`: 77
- `crm_deal_detail_controller_state.dart`: 27
