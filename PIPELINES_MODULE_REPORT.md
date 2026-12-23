# CRM → Pipelines Module Report (Read-Only Inspection)

**URL inspected:** `https://bulkchat360.akilamtechnologynexus.com/crm/pipelines`  
**Tenant / User Observed:** `Akilam-Technology` — `Social Team` (`ADMIN`, BulkChat `v1.20.0`)  
**Inspection Date:** 2026-12-23  
**Mode:** Strictly **READ-ONLY** (no mutations; modal closed via Cancel).  
**Viewport Observed:** `1278×810` (`devicePixelRatio: 2`)

---

## 1. Screenshots
- **Main Pipelines page:** [pipelines_main.png](reference/screenshots/pipelines_main.png)
- **New from preset modal:** [pipelines_preset_modal.png](reference/screenshots/pipelines_preset_modal.png)

---

## 2. Screen Layout & UI

### Header & Pipeline Switcher
- **Title (H1):** `Pipelines`
- **Subtitle:** `Create and manage sales pipelines and the stages your deals move through.`
- **Switcher Chips:** `finance (1)` (default active), `Generic sales (0)`
- **Primary Button:** `New from preset` (opens preset modal)

### Active Pipeline Card (`finance`)
- **Heading:** `finance` | badge: `finance` (`industry_key`)
- **Rule caption:** `One open lead per contact — a repeat enquiry appends to the existing one.` (`allow_multiple_open_leads == false`)
- **Stage Table Columns:** `ORDER`, `STAGE`, `TYPE` (`Open`, `Won`, `Lost`), `PROBABILITY` (`0–100%`), `SLA (HOURS)`, `Remove`
- **Observed Stages (`finance`):**
  1. `New lead` | `Open` | `10%` | `1h SLA`
  2. `Contacted` | `Open` | `20%` | `24h SLA`
  3. `Eligibility / KYC` | `Open` | `40%` | `48h SLA`
  4. `Documents collected` | `Open` | `60%` | `72h SLA`
  5. `Proposal / sanction` | `Open` | `85%` | `72h SLA`
  6. `Disbursed / issued` | `Won` | `100%` | `—`
  7. `Rejected` | `Lost` | `0%` | `—`
- **Footer Buttons:** `Add stage`, `Save stages` (disabled until dirty)

### "Create a pipeline from an industry preset" Modal (9 client-side presets)
`Real estate`, `Education & coaching`, `Healthcare & clinics`, `Ecommerce & D2C`, `Travel & hospitality`, `Finance & insurance`, `B2B services & SaaS`, `Automotive`, `Generic sales` — with preview of stages & extra lead fields, optional `Pipeline name`, and `Make this the default pipeline for new leads` checkbox.

---

## 3. Network APIs (Auth Redacted)
Auth: Cookie-based (`accessToken` `<REDACTED>` + `x-csrf-token` `<REDACTED>`).
1. `GET /api/v1/pipelines` → `304 Not Modified` (cached; full shape documented in [CRM_DASHBOARD_MODULE_REPORT.md](CRM_DASHBOARD_MODULE_REPORT.md))
   - `{ success: true, data: [{ id, tenant_id, name, industry_key, description, is_default, allow_multiple_open_leads, status, lead_count, stages: [{ id, name, stage_key, stage_type, probability, sla_hours, color, sort_order, is_active }] }] }`
