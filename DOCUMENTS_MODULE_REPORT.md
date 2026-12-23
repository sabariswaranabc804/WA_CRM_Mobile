# CRM → Documents Module Report (Deep Read-Only Inspection)

**URL inspected:** `https://bulkchat360.akilamtechnologynexus.com/crm/documents`  
**Tenant / User Observed:** `Akilam-Technology` — `Social Team` (`ADMIN`, BulkChat `v1.20.0`)  
**Inspection Date:** 2026-12-23  
**Mode:** Strictly **READ-ONLY** (zero mutations; JS bundle inspected for exact payloads).

---

## 1. Screenshots
- **Main Documents page:** [documents_main.png](reference/screenshots/documents_main.png)
- **Upload Document modal:** [documents_upload_modal.png](reference/screenshots/documents_upload_modal.png)

---

## 2. Layout, KPIs, Tabs & Filters
- **6 KPI Cards:** `Total documents` (`uploaded_this_month`), `Contracts`, `Proposals`, `Quotations`, `Invoices`, `Agreements` (`total_bytes` stored)
- **5 Category Tabs:** `All`, `Contract`, `Proposal`, `Invoice`, `Agreement`
- **Filters:** Search (`Search name, tag, deal or lead…`), `Related to` (`all`, `deal`, `lead`, `contact`, `none`), `Uploaded by` (`all`, `me`), `Tag` (from `GET /crm/documents/tags`)
- **Upload Modal:** File dropzone (`.pdf,.doc,.docx,.xls,.xlsx,.ppt,.pptx,.png,.jpg,.jpeg,.webp,.csv,.txt`, up to 20 MB), `Name`, `Type` (`contract`, `proposal`, `quotation`, `invoice`, `agreement`, `brochure`, `kyc`, `document`, `other`), `Related to` (`none`, `deal`, `lead`), `Tags`, `Description`.

---

## 3. Exact APIs & Payloads (Auth Redacted)
- `GET /api/v1/crm/documents?page=1&limit=20&category=&related_type=&uploaded_by=&tag=&q=`
- `GET /api/v1/crm/documents/stats` → `{ total, by_category, uploaded_this_month, uploaded_last_month, total_bytes }`
- `GET /api/v1/crm/documents/tags` → `{ success: true, data: [] }`
- `POST /api/v1/crm/documents` (`multipart/form-data`: `file`, `name`, `category`, optional `description`, `tags`, `related_type`, `related_id`)
- `PATCH /api/v1/crm/documents/:id` (`{ name, category, tags, description }`)
- `DELETE /api/v1/crm/documents/:id`
- `GET /api/v1/crm/documents/:id/file` (`?inline=1` for preview)
