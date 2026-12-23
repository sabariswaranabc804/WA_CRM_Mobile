# CRM → Setup Module Report (Deep Read-Only Inspection)

**URL inspected:** `https://bulkchat360.akilamtechnologynexus.com/settings/crm`  
**Tenant / User Observed:** `Akilam-Technology` — `Social Team` (`ADMIN`, BulkChat `v1.20.0`)  
**Inspection Date:** 2026-12-23  
**Mode:** Strictly **READ-ONLY** (zero mutations; JS bundle inspected for exact endpoints).

---

## 1. Screenshot
- **CRM Setup — Enquiry routing tab:** [crm_setup_routing.png](reference/screenshots/crm_setup_routing.png)

---

## 2. All 7 Tabs
1. **`Enquiry routing`** — Chatbot (`lead` vs `deal`), Ads (`lead` vs `deal`)
2. **`Assignment rules`** — `GET /api/v1/pipelines/rules`, toggle active (`PATCH`), delete (`DELETE`)
3. **`Teams`** — `GET /api/v1/teams`, delete (`DELETE`)
4. **`Lead sources`** — 16 built-in + custom items (`{ key, label, active, built_in }`)
5. **`Lead statuses`** — editable labels for `new`, `contacted`, `qualified`, `unqualified`
6. **`Lost & unqualified reasons`** — add/remove `lost_reasons` & `unqualified_reasons`
7. **`Document types`** — 9 items (`{ key, label, active }`)

---

## 3. Exact APIs (Auth Redacted)
- `GET /api/v1/crm/settings` & `PUT /api/v1/crm/settings`
- `GET /api/v1/pipelines/rules`, `POST /api/v1/pipelines/rules`, `PATCH /api/v1/pipelines/rules/:id`, `DELETE /api/v1/pipelines/rules/:id`
- `GET /api/v1/teams`, `POST /api/v1/teams`, `PATCH /api/v1/teams/:id`, `DELETE /api/v1/teams/:id`
