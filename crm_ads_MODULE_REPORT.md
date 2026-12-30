# CRM → Ads Module Report (`crm_ads_MODULE_REPORT.md`)

**Production URL:** `https://bulkchat360.akilamtechnologynexus.com/crm/ads`  
**App Version Inspected:** BulkChat `v1.20.1`  
**Mode:** Strictly **READ-ONLY** (zero mutations).  
**Screenshots:**
- [ads_analytics.png](reference/screenshots/ads_analytics.png)
- [ads_conversations.png](reference/screenshots/ads_conversations.png)
- [ads_campaigns.png](reference/screenshots/ads_campaigns.png)

---

## 1. Tabs, Filters & Modals
- **3 Tabs:** `Analytics`, `Conversations`, `Campaigns`.
- **Tab 1 — `Analytics`:**
  - Date range selector: `7`, `30`, `90`, `365` days.
  - **`Record spend` button** → `Record ad spend` modal:
    - Shows `Create a campaign first — spend has to belong to one.` when no campaigns exist (`Save spend` disabled).
    - Exact fields: `Campaign` (required select), `Date` (`date`, required, max today), `Amount spent (₹)` (number, required, `min=0`, `step=0.01`), `Impressions (optional)` (number, `min=0`).
    - Endpoint: **`POST /api/v1/ads/campaigns/:campaignId/spend`** with `{ spend_date, spend, impressions }`.
  - 6 KPIs: `AD SPEND`, `LEADS`, `PURCHASES`, `COST PER LEAD`, `COST PER PURCHASE`, `ROAS`.
  - `Campaign performance` section.
- **Tab 2 — `Conversations`:**
  - Search: `Search by name, phone, or ad headline…`
  - `Lead status`: `all`, `open`, `won`, `lost`, `none`.
  - **`Campaign` dropdown:** `all` (`All campaigns`) + live campaigns.
- **Tab 3 — `Campaigns`:**
  - `New ad campaign` modal: `Campaign name`, `Platform` (`meta`/`google`/`tiktok`/`other`), `Status` (`active`/`paused`/`archived`), `Meta campaign ID (optional)`, `Ad IDs` textarea.

## 2. Exact API Endpoints
- `GET /api/v1/ads/analytics?days=30` (`totals`, `campaigns[]`, `series[]`, `unmapped_ads[]`)
- `GET /api/v1/ads/conversations?days=30&page=1&limit=25[&q=][&lead_status=][&campaign_id=]`
- `GET /api/v1/ads/campaigns`
- `POST /api/v1/ads/campaigns`
- `PATCH /api/v1/ads/campaigns/:id`
- `DELETE /api/v1/ads/campaigns/:id`
- `POST /api/v1/ads/campaigns/map-ads`
- `GET /api/v1/ads/spend`
- `POST /api/v1/ads/campaigns/:campaignId/spend`
- `DELETE /api/v1/ads/spend/:id`

## 3. Permissions
- `ads.view`, `ads.manage`.

## 4. Flutter Gap Analysis (`lib/features/crm/ads/`)
| Feature | Admin Panel | Existing Flutter | Missing/Bug | Required Work |
|---|---|---|---|---|
| **`Record spend` modal** | `POST /api/v1/ads/campaigns/:id/spend` | **MISSING** | Missing button, sheet & repo method | Add `Record spend` sheet gated by `ads.manage` |
| **Conversations `Campaign` filter** | Dropdown `all` + live campaigns | **MISSING** | Only search & `lead_status` chips exist | Add `Campaign` filter sheet/chip option |
| **Edit/Delete campaign** | Endpoints exist in bundle | Create-only | Missing edit/delete UI when campaigns exist | Add quick-action menu (`Edit`, `Delete`) gated by `ads.manage` |

## 5. Current Non-Generated Line Counts
- `crm_ads_tabs.dart`: 388
- `crm_ad_campaign_form_sheet.dart`: 206
- `crm_ads_model.dart`: 139
- `crm_ads_screen.dart`: 134
- `crm_ads_controller.dart`: 113
- `crm_ads_repository.dart`: 98
- `crm_ads_controller_state.dart`: 35
- `crm_ads_params.dart`: 25
