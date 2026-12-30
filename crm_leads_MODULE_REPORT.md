# CRM → Leads Module Report (`crm_leads_MODULE_REPORT.md`)

**Production URL:** `https://bulkchat360.akilamtechnologynexus.com/crm/leads`  
**App Version Inspected:** BulkChat `v1.20.1`  
**Mode:** Strictly **READ-ONLY** (zero mutations).  
**Screenshots:**
- [leads_list.png](reference/screenshots/leads_list.png)
- [leads_create_modal.png](reference/screenshots/leads_create_modal.png)
- [leads_detail_drawer.png](reference/screenshots/leads_detail_drawer.png)

---

## 1. Layout, KPIs, Tabs & Filters
- **6 KPI Cards:** `Total leads` (`new this month`), `New`, `Qualified`, `Converted` (`this month`), `Won` (`Deals from leads`), `Lost` (`Deals from leads`).
- **6 Status Tabs (with live counts):** `All leads`, `New`, `Contacted`, `Qualified`, `Unqualified`, `Converted`.
- **Search:** `Search name, phone, email, company…`
- **Filter Dropdowns:**
  - **Source (`source`):** `""` (`All sources`), `whatsapp`, `website_form`, `facebook_ads`, `instagram`, `google_ads`, `referral`, `campaign`, `walk_in`, `phone`, `email`, `event`, `import`, `manual`, `other`, `chatbot`, `ctwa_ad`.
  - **Owner (`owner_id`):** `""` (`All owners`), `me` (`Me`), `unassigned` (`Unassigned`), plus team user IDs.
  - **Sort (`sort`):** `created_at` (`Newest first`), `score` (`Highest score`), `next_follow_up` (`Next follow-up`), `value` (`Highest value`), `name` (`Name A–Z`).
- **Pagination:** `page=1`, `limit=20`.

## 2. Lead Detail Drawer & Forms
- **Header:** Avatar, `name`, `reference` (`L-1`), status badge, `tel:` & `wa.me` quick links, converted banner + `Open deal` link (`/crm/deals/:converted_deal_id`).
- **Overview:** `Phone`, `Email`, `Company`, `Industry`, `Location`, `Source`, `Owner`, `Created`.
- **`NEXT FOLLOW-UP`:** Read-only in drawer (`"None scheduled"` when null). Edited via **Edit lead** modal (`#next-follow-up`, `input[type="datetime-local"]`, API field **`next_follow_up_at`** via `PATCH /api/v1/crm/leads/:id`).
- **Lead Score:** Score out of 100 + potential label.
- **Documents Section:** **`Upload`** button (`POST /api/v1/crm/documents`, `related_type="lead"`, `related_id=:id`, checkbox **`Also show on the deal`** → `share_linked="true"`).

## 3. Exact API Contracts (Auth Redacted)
- `GET /api/v1/crm/leads?page=1&limit=20&sort=created_at[&status=][&source=][&owner_id=][&q=]` → `200 OK`
  - Item keys: `id`, `tenant_id`, `name`, `phone`, `email`, `company`, `industry`, `location`, `source`, `source_detail`, `status`, `score`, `owner_id`, `contact_id`, `estimated_value_paise`, `next_follow_up_at`, `notes`, `unqualified_reason`, `converted_deal_id`, `converted_at`, `converted_by`, `created_by`, `created_at`, `updated_at`, `conversation_id`, `channel_account_id`, `attributes`, `owner_name`, `created_by_name`, `deal_title`, `deal_status`, `reference`, `field_access`.
- `POST /api/v1/crm/leads` — Create lead
- `PATCH /api/v1/crm/leads/:id` — Edit lead (including `next_follow_up_at`, `status`, `notes`)
- `DELETE /api/v1/crm/leads/:id` — Delete lead
- `POST /api/v1/crm/leads/:id/convert` — Convert lead to deal
- `POST /api/v1/crm/documents` — Upload linked lead document (`share_linked="true"`)

## 4. Permissions
- `crm_lead.view`, `crm_lead.create`, `crm_lead.edit`, `crm_lead.delete`, `crm_lead.convert`, `lead.create`, `crm_document.view`, `crm_document.upload`.

## 5. Flutter Gap Analysis (`lib/features/crm/leads/`)
| Feature | Admin Panel | Existing Flutter | Missing/Bug | Required Work |
|---|---|---|---|---|
| **Next follow-up** | Displays formatted `next_follow_up_at` or `None scheduled`; editable in Edit Lead modal | Drawer shows `None scheduled` (read-only); verify `next_follow_up_at` picker in `CrmLeadFormSheet` | Verify/complete date-time picker & ISO submission in Edit Lead form + display sync | Inspect `crm_lead_form_sheet.dart` & ensure `next_follow_up_at` saves & refreshes cleanly |
| **Upload document** | `Upload` button with `Also show on the deal` (`share_linked`) | **Implemented** in `crm_lead_detail_sheet.dart` | Refresh lead docs in-place after upload (currently pops sheet) | Keep working; optionally refresh lead docs smoothly |
| **List/KPIs/Filters/Sort** | 6 KPIs, 6 status tabs, Source/Owner/Sort | Implemented | Verify `next_follow_up` sort option & pagination | Verify against exact keys |

## 6. Current Non-Generated Line Counts
- `crm_lead_form_sheet.dart`: 627
- `crm_leads_screen.dart`: 549
- `crm_lead_detail_sheet.dart`: 545
- `crm_leads_filter_sheet.dart`: 313
- `convert_lead_sheet.dart`: 239
- `crm_leads_controller.dart`: 237
- `crm_leads_repository.dart`: 174
- `crm_lead_params.dart`: 132
- `crm_lead_card.dart`: 129
- `crm_lead_model.dart`: 112
- `crm_leads_controller_state.dart`: 44
