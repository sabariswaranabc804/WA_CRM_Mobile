# CRM → Reports Module Report (Deep Read-Only Inspection)

**URL inspected:** `https://bulkchat360.akilamtechnologynexus.com/crm/reports`  
**Tenant / User Observed:** `Akilam-Technology` — `Social Team` (`ADMIN`, BulkChat `v1.20.0`)  
**Inspection Date:** 2026-12-23  
**Mode:** Strictly **READ-ONLY** (zero mutations; no CSV downloads triggered).

---

## 1. Screenshot
- **CRM Reports page:** [reports_main.png](reference/screenshots/reports_main.png)

---

## 2. Layout, Filters, KPIs & Sections
- **Filters:** `Period` (7 presets), `Pipeline` (`Default pipeline`, `finance`, `Generic sales`), `Owner` (`All owners`, `Me`, `Unassigned`, + team users)
- **5 KPI Cards:** `New deals`, `Won deals`, `Lost deals`, `Won revenue`, `Win rate` (all nested `{ value, previous, change_pct }` objects)
- **8 Sections (7 with CSV export):**
  1. `Deals created vs won` (`section=trend`)
  2. `Funnel · <pipeline>` (`section=funnel`)
  3. `Average time in stage` (`section=stages`)
  4. `Owner performance` (`section=owners`)
  5. `By source` (`section=sources`)
  6. `By channel` (`section=channels`)
  7. `Lost reasons` (`section=lost_reasons`)
  8. `Activity` (tasks created/completed/due today/overdue + logged count by type)

---

## 3. Exact APIs (Auth Redacted)
1. `GET /api/v1/crm/reports?from=<YYYY-MM-DD>&to=<YYYY-MM-DD>&pipeline_id=&owner_id=` → `200 OK`
2. `GET /api/v1/crm/reports/export?from=<YYYY-MM-DD>&to=<YYYY-MM-DD>&section=<section>&pipeline_id=&owner_id=` → CSV text (`crm.report.export` permission)
