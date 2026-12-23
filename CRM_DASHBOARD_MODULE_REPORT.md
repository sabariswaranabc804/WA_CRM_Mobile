# CRM → Dashboard Module Report (Read-Only Inspection)

**Source:** Production Admin Panel — `https://bulkchat360.akilamtechnologynexus.com/crm/dashboard`  
**Tenant / User Observed:** `Akilam-Technology` — `Social Team` (`ADMIN`, BulkChat `v1.20.0`)  
**Inspection Date:** 2026-12-23  
**Mode:** Strictly **READ-ONLY** (no mutations; filters restored to defaults).  
**Viewport Observed:** `1278×810` (`devicePixelRatio: 2`)

---

## 1. Screen Layout & UI

### Screenshot
- **Full-page CRM Dashboard:** [crm_dashboard.png](reference/screenshots/crm_dashboard.png)

### Header, Breadcrumb & Filter Controls
- **Breadcrumb / Eyebrow:** `CRM`
- **Page Title (H1):** `CRM dashboard`
- **Subtitle:** `Deals, follow-ups and your sales pipeline at a glance · 1 Dec – 23 Dec` (date range updates dynamically with Period)
- **3 Filter Dropdowns** (no extra buttons in header):
  1. **Period** (`aria-label="Period"`, default: `this_month` → `This month`)
     - `this_month` → `This month`
     - `last_month` → `Last month`
     - `last_7` → `Last 7 days`
     - `last_30` → `Last 30 days`
     - `last_90` → `Last 90 days`
     - `this_quarter` → `This quarter`
     - `this_year` → `This year`
  2. **Pipeline** (`aria-label="Pipeline"`, default: `""` → `Default pipeline`)
     - `""` → `Default pipeline`
     - `10009` → `finance`
     - `1` → `Generic sales`
  3. **Owner** (`aria-label="Owner"`, default: `""` → `All owners`)
     - `""` → `All owners`
     - `me` → `Me`
     - `unassigned` → `Unassigned`
     - `7` → `Social Team`
     - `10` → `emp-vimal`
     - `10020` → `sp`
     - `10025` → `kirush`
     - `10027` → `sabari`
     - `10034` → `ajinkya`

---

### KPI Summary Cards (4 Cards)
| # | Label | Observed Value | Subtext / Trend |
|---|---|---|---|
| 1 | **New deals** | `1` | `No data last period` (when `change_pct === null`) |
| 2 | **Open deals** | `1` | `₹5,000 in pipeline` |
| 3 | **Won deals** | `0` | `0% vs previous` |
| 4 | **Won revenue** | `₹0` | `0% vs previous` |

---

### Dashboard Sections / Cards
1. **`Deal conversion funnel`** | badge: `0% win rate`
   - Horizontal bars per open/won stage showing count & `%` of first stage (`reached`, `pct_of_first`).
   - Empty state: `No deals created in this period.`
2. **`Sales pipeline · finance (₹5,000)`** (`Sales pipeline · <pipeline_name> (<open_value>)`)
   - Link: `View pipeline` → `/crm/deals`
   - Horizontal stage columns (`open`, `won`, `lost` stages) showing count, value, and clickable deal cards (`Pugazh S ₹5,000` → `/crm/deals/2`), or `No deals`.
3. **`Deal sources`**
   - Donut/pie chart with center metric (`1 Deals`) and legend (`Crm Lead — 1 (100%)`).
   - Empty state: `No data`
4. **`Agent performance`**
   - Link: `Reports` → `/crm/reports`
   - Columns: `Owner`, `Deals`, `Won`, `Win rate`, `Revenue`.
   - Observed row: `K` `kirush` | `1` | `0` | `0%` | `₹0`.
   - Empty state: `No data`
5. **`Won vs lost deals`**
   - Chart / empty state: `No data` (when `won === 0 && lost === 0`).
6. **`Today's activities (0)`**
   - Link: `View all` → `/crm/deals`
   - Empty state: `Nothing due today.`
7. **`Pending follow-ups (0)`**
   - Link: `View all` → `/crm/deals`
   - Empty state: `No pending follow-ups for the next 7 days.`

---

## 2. Network APIs

**Auth Mechanism:** Cookie-based auth (`accessToken` HttpOnly cookie + `x-csrf-token: <REDACTED>`).

### 2.1 Pipelines Lookup
- **Endpoint:** `GET /api/v1/pipelines`
- **Status:** `304 Not Modified` (cached)
- **Response Shape:**
```json
{
  "success": true,
  "data": [
    {
      "id": "10009",
      "tenant_id": "5",
      "name": "finance",
      "industry_key": "finance",
      "description": "Document-heavy funnel — eligibility and KYC gate the deal.",
      "is_default": true,
      "allow_multiple_open_leads": false,
      "status": "active",
      "created_by": "7",
      "created_at": "2026-12-11T11:49:17.406Z",
      "updated_at": "2026-12-11T11:49:17.406Z",
      "stages": [
        {
          "id": "10057",
          "tenant_id": "5",
          "pipeline_id": "10009",
          "stage_key": "new",
          "name": "New lead",
          "stage_type": "open",
          "probability": 10,
          "sla_hours": 1,
          "color": null,
          "sort_order": 0,
          "is_active": true
        }
      ],
      "lead_count": 1
    }
  ]
}
```

### 2.2 CRM Dashboard Data
- **Endpoint:** `GET /api/v1/crm/dashboard`
- **Query Params observed:**
  - Initial load: `?from=2026-12-01&to=2026-12-23`
  - Period (`last_30`): `?from=2026-11-24&to=2026-12-23`
  - Pipeline (`Generic sales`): `?from=2026-11-24&to=2026-12-23&pipeline_id=1`
  - Owner (`Me`): `?from=2026-11-24&to=2026-12-23&pipeline_id=1&owner_id=me`
- **Status:** `200 OK`
- **Exact Response JSON:**
```json
{
  "success": true,
  "data": {
    "period": { "from": "2026-12-01", "to": "2026-12-23" },
    "previous_period": { "from": "2026-11-08", "to": "2026-11-30" },
    "pipeline": { "id": "10009", "name": "finance" },
    "kpis": {
      "new_deals": { "value": 1, "previous": 0, "change_pct": null },
      "won_deals": { "value": 0, "previous": 0, "change_pct": 0 },
      "lost_deals": { "value": 0, "previous": 0, "change_pct": 0 },
      "won_revenue_paise": { "value": 0, "previous": 0, "change_pct": 0 },
      "conversion_rate": { "value": 0, "previous": 0, "change_pct": 0 },
      "new_pipeline_value_paise": 500000,
      "open_deals": 1,
      "open_value_paise": 500000,
      "overdue_deals": 0,
      "avg_cycle_days": 0
    },
    "funnel": [
      { "stage_id": "10057", "name": "New lead", "color": null, "stage_type": "open", "reached": 1, "pct_of_first": 100, "step_conversion": 100 },
      { "stage_id": "10058", "name": "Contacted", "color": null, "stage_type": "open", "reached": 1, "pct_of_first": 100, "step_conversion": 100 },
      { "stage_id": "10059", "name": "Eligibility / KYC", "color": null, "stage_type": "open", "reached": 0, "pct_of_first": 0, "step_conversion": 0 },
      { "stage_id": "10060", "name": "Documents collected", "color": null, "stage_type": "open", "reached": 0, "pct_of_first": 0, "step_conversion": 0 },
      { "stage_id": "10061", "name": "Proposal / sanction", "color": null, "stage_type": "open", "reached": 0, "pct_of_first": 0, "step_conversion": 0 },
      { "stage_id": "10062", "name": "Disbursed / issued", "color": null, "stage_type": "won", "reached": 0, "pct_of_first": 0, "step_conversion": 0 }
    ],
    "pipeline_snapshot": [
      {
        "stage": { "id": "10057", "name": "New lead", "color": null, "stage_type": "open" },
        "count": 1,
        "value_paise": 500000,
        "deals": [
          { "id": "2", "title": "Pugazh S", "contact_name": "Pugazh S", "value_paise": 500000, "channel": null }
        ]
      },
      { "stage": { "id": "10058", "name": "Contacted", "color": null, "stage_type": "open" }, "count": 0, "value_paise": 0, "deals": [] },
      { "stage": { "id": "10059", "name": "Eligibility / KYC", "color": null, "stage_type": "open" }, "count": 0, "value_paise": 0, "deals": [] },
      { "stage": { "id": "10060", "name": "Documents collected", "color": null, "stage_type": "open" }, "count": 0, "value_paise": 0, "deals": [] },
      { "stage": { "id": "10061", "name": "Proposal / sanction", "color": null, "stage_type": "open" }, "count": 0, "value_paise": 0, "deals": [] },
      { "stage": { "id": "10062", "name": "Disbursed / issued", "color": null, "stage_type": "won" }, "count": 0, "value_paise": 0, "deals": [] },
      { "stage": { "id": "10063", "name": "Rejected", "color": null, "stage_type": "lost" }, "count": 0, "value_paise": 0, "deals": [] }
    ],
    "sources": [
      { "label": "crm_lead", "deals": 1, "won_count": 0, "lost_count": 0, "value_paise": 500000, "won_value_paise": 0, "win_rate": 0 }
    ],
    "owners": [
      { "owner_id": "10025", "owner_name": "kirush", "deals": 1, "open_count": 1, "won_count": 0, "lost_count": 0, "won_value_paise": 0, "win_rate": 0, "activities": 0 }
    ],
    "won_lost": { "won": 0, "lost": 0 },
    "today_tasks": { "total": 0, "items": [] },
    "pending_follow_ups": { "total": 0, "items": [] }
  }
}
```

---

## 3. User Flows
- Changing **Period**, **Pipeline**, or **Owner** immediately re-fetches `GET /api/v1/crm/dashboard` with `from`, `to`, and optional `pipeline_id`, `owner_id`.
- **KPI cards** are static display only (not clickable).
- **Navigation links:**
  - `View pipeline` → `/crm/deals`
  - Deal card (`Pugazh S ₹5,000`) → `/crm/deals/2`
  - `Reports` → `/crm/reports`
  - `View all` (Today's activities) → `/crm/deals`
  - `View all` (Pending follow-ups) → `/crm/deals`
