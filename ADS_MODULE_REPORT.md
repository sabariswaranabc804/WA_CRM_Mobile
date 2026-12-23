# CRM → Ads Module Report (Read-Only Inspection)

**URL inspected:** `https://bulkchat360.akilamtechnologynexus.com/crm/ads`  
**Tenant / User Observed:** `Akilam-Technology` — `Social Team` (`ADMIN`, BulkChat `v1.20.0`)  
**Inspection Date:** 2026-12-23  
**Mode:** Strictly **READ-ONLY** (no mutations; modals closed via Cancel).  
**Viewport Observed:** `1278×810` (`devicePixelRatio: 2`)

---

## 1. Screenshots
- **Analytics tab:** [ads_analytics.png](reference/screenshots/ads_analytics.png)
- **Conversations tab:** [ads_conversations.png](reference/screenshots/ads_conversations.png)
- **Campaigns tab:** [ads_campaigns.png](reference/screenshots/ads_campaigns.png)

---

## 2. Screen Layout & UI

### Header & Global Controls
- **Title (H1):** `Ads`
- **Subtitle:** `What your Click-to-WhatsApp ads cost, and what they brought back.`
- **Date Range Dropdown:** `7` (`Last 7 days`), `30` (`Last 30 days`, default), `90` (`Last 90 days`), `365` (`Last 12 months`)
- **Action Button:** `Record spend` (opens `Record ad spend` modal)
- **3 Tabs:** `Analytics`, `Conversations`, `Campaigns`

### Tab 1: `Analytics`
- **6 KPI Cards:**
  1. `AD SPEND` (`₹0`, subtext: `No spend recorded yet`)
  2. `LEADS` (`0`, subtext: `from 0 clicks`)
  3. `PURCHASES` (`0`)
  4. `COST PER LEAD` (`—` when null, subtext: `No leads in this range`)
  5. `COST PER PURCHASE` (`—` when null, subtext: `Nothing closed yet`)
  6. `ROAS` (`—` when null, subtext: `Needs recorded spend`)
- **Section:** `Campaign performance` (empty: `No ad activity in this range.`)

### Tab 2: `Conversations`
- **Filters:** Search (`Search by name, phone, or ad headline…`), **Lead status** (`all` `Any outcome`, `open` `Lead open`, `won` `Lead won`, `lost` `Lead lost`, `none` `No lead created`), **Campaign** (`all` `All campaigns` + campaigns)
- **Section:** `Click-to-WhatsApp conversations` | badge: `0 clicks` (empty: `No ad-driven conversations in this range.`)

### Tab 3: `Campaigns`
- **Action Button:** `New campaign` (opens `New ad campaign` modal)
- **Empty State:** `No campaigns yet.`

### Modals
- **A. `Record ad spend`:** Shows `Create a campaign first — spend has to belong to one.` when no campaigns exist.
- **B. `New ad campaign` (5 fields):**
  1. `Campaign name` (text, placeholder `Home Loan Campaign`)
  2. `Platform` (`meta` [default], `google`, `tiktok`, `other`)
  3. `Status` (`active` [default], `paused`, `archived`)
  4. `Meta campaign ID (optional)` (text)
  5. `Ad IDs` (textarea, one per line or comma-separated)

---

## 3. Network APIs (Auth Redacted)
Auth: Cookie-based (`accessToken` `<REDACTED>` + `x-csrf-token` `<REDACTED>`).

1. `GET /api/v1/ads/analytics?days=30` → `200 OK`
```json
{
  "success": true,
  "data": {
    "range": { "from": "<ISO>", "to": "<ISO>" },
    "totals": {
      "spend_paise": 0, "spend": 0, "revenue_paise": 0, "revenue": 0,
      "clicks": 0, "new_contacts": 0, "leads": 0, "won_leads": 0,
      "cpl_paise": null, "cpl": null, "cpa_paise": null, "cpa": null,
      "roas": null, "lead_rate": null, "close_rate": null
    },
    "campaigns": [], "series": [], "unmapped_ads": []
  }
}
```
2. `GET /api/v1/ads/campaigns` → `200 OK` (`{ "success": true, "data": [] }`)
3. `GET /api/v1/ads/conversations?days=30&page=1&limit=25` → `200 OK` (`{ "success": true, "data": { "attributions": [], "total": 0 } }`)
