# CRM → Documents Module Report (`crm_documents_MODULE_REPORT.md`)

**Production URL:** `https://bulkchat360.akilamtechnologynexus.com/crm/documents`  
**App Version Inspected:** BulkChat `v1.20.1`  
**Mode:** Strictly **READ-ONLY** (zero mutations).  
**Screenshots:**
- [documents_main.png](reference/screenshots/documents_main.png)
- [documents_upload_modal.png](reference/screenshots/documents_upload_modal.png)

---

## 1. Layout, KPIs, Filters & Row Actions
- **Stats API (`GET /api/v1/crm/documents/stats`):**
  `{ total, by_category, uploaded_this_month, uploaded_last_month, total_bytes }`
- **Dynamic Category Chips:** `All`, `Contract`, `Proposal`, `Invoice`, `Agreement`, plus dynamic categories present in `by_category` (e.g., `Other (1)`).
- **Search & Filters:** `Search name, tag, deal or lead…`, `Related to` (`""`/`deal`/`lead`/`contact`/`none`), `Uploaded by` (`""`/`me`), `Tag` (`""` + dynamic tags).
- **Exact 4 Row Actions:**
  1. `View` → `GET /api/v1/crm/documents/:id/file?inline=1`
  2. `Download` → `GET /api/v1/crm/documents/:id/file`
  3. `Edit` → `PATCH /api/v1/crm/documents/:id`
  4. `Delete` → `DELETE /api/v1/crm/documents/:id`

## 2. Upload Document Modal (`POST /api/v1/crm/documents`, `multipart/form-data`)
- Allowed extensions: `.pdf,.doc,.docx,.xls,.xlsx,.ppt,.pptx,.png,.jpg,.jpeg,.webp,.csv,.txt`
- **Max file size:** **`20 MB`** (validate client-side before uploading!)
- **Exact FormData Fields:**
  - `file` (required)
  - `name` (optional — defaults to `file.name`)
  - `category` (`contract`, `proposal`, `quotation`, `invoice`, `agreement`, `brochure`, `kyc`, `document`, `other`)
  - `related_type` (`""` = shared, `deal`, `lead`) + record picker for `related_id`
  - `share_linked` (`"true"` when checkbox checked)
  - `tags` (comma-separated, up to 10)
  - `description` (max 2000 chars)

## 3. Permissions
- `crm_document.view`, `crm_document.upload`, `crm_document.delete`.

## 4. Flutter Gap Analysis (`lib/features/crm/documents/`)
| Feature | Admin Panel | Existing Flutter | Missing/Bug | Required Work |
|---|---|---|---|---|
| **View & Download actions** | `GET /api/v1/crm/documents/:id/file[?inline=1]` | **Implemented** via `CrmDocumentFileActions` | — | Keep working |
| **Dynamic category chips** | Includes `Other (1)` etc. | **Implemented** | — | Keep working |
| **Upload modal `Related to` picker** | `Nothing (shared)` / `A deal` / `A lead` + record picker | **MISSING** in standalone `/crm/documents` upload sheet (only locked when opened from Lead/Deal) | Missing selector + `20 MB` client-side size validation | Add `Related to` (`None`/`Deal`/`Lead`) + record selector & 20 MB check |
| **Upload progress indicator** | Shows upload state | Spinner only | Consider clean uploading progress text/bar | Add clear feedback |

## 5. Current Non-Generated Line Counts
- `crm_documents_screen.dart`: 428
- `crm_document_modals.dart`: 421
- `crm_documents_repository.dart`: 158
- `crm_documents_controller.dart`: 148
- `crm_document_model.dart`: 112
- `crm_document_file_actions.dart`: 87
- `crm_documents_controller_state.dart`: 39
