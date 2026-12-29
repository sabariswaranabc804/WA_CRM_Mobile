---
description: Architecture, reuse, permission, UI, and verification rules for wa_crm_mobile
---

# WA_CRM_Mobile Project Rules

## 1. Architecture & Data Flow (Strict)
Follow: `Screen → @riverpod Controller → @riverpod Repository → ApiClient`

- Feature folder structure under `lib/features/<module>/`:
  - `data/<module>_repository.dart` — API calls and JSON → Model mapping only. No UI state or `BuildContext`.
  - `domain/models/<module>_model.dart` — Request/response models, `fromJson`, and display helpers only.
  - `presentation/controllers/<module>_controller.dart` — State management & async actions.
  - `presentation/controllers/state/<module>_controller_state.dart` — Separate `@freezed` state class. Never inline state or model classes inside controllers or repositories.
  - `presentation/screens/<module>_screen.dart` — UI layout, watching state, navigation, and snackbars.
  - `presentation/widgets/` — Extracted cards, filter sheets, detail sheets, and form sheets.

## 2. File Size & Reuse Rules
- Every non-generated `.dart` file must be strictly **< 800 lines** (split large UI into `presentation/widgets/`).
- Strictly reuse `lib/core/` helpers before creating new ones:
  - `AppColors`, `AppSpacing`, `AppRadius` (`lib/core/constants/`)
  - `ApiEndpoints` (`lib/core/constants/api_endpoints.dart`)
  - `ApiClient` (`lib/core/network/api_client.dart` — use `getRawTextApiConnection` for CSV/plain text)
  - `apiErrorMessage(e)` (`lib/core/network/api_exception.dart`)
  - `json_utils.dart`, `debouncer.dart`, and feature shared helpers (e.g. `crm_formatters.dart`, `crm_chart_helpers.dart`)
- Strictly reuse `lib/shared/widgets/` (exported via `widgets.dart`):
  - `AppCard`, `AppInput`, `AppPhoneInput`, `AppButton`, `AppBadge`, `AppAvatar`, `AppInfoRow`, `AppLoader`, `AppEmptyState`, `AppErrorState`, `showAppBottomSheet`, `showAppSelectSheet`, `showConfirmDialog`, `showAppSnack`
  - Charts (`lib/shared/widgets/charts/`): `AppBarChartCard`, `AppLineChartCard`, `AppPieChartCard` (`fl_chart`)
- Zero hardcoded colors or spacing values. Never duplicate helpers/widgets used in 2+ places.
- Never invent API endpoints or use mock data.

## 3. Role-Based Permissions (`/api/v1/auth/me`)
- Always use `can(ref, key)`, `PermissionGate`, and `NoAccessView` from `lib/core/auth/permission_guard.dart`.
- Gate screen bodies with `*.view` → render `NoAccessView(moduleName: ...)` when denied.
- Gate every Create / Edit / Assign / Delete / Export / Upload / Approve button, FAB, and quick-action item with its exact permission key.

## 4. Enterprise Mobile UI/UX Standards
- Replace wide desktop tables with scannable mobile cards (title + status badge + quick-action menu).
- Handle Loading (`AppLoader`), Empty (`AppEmptyState`), and Error (`AppErrorState` with retry) states on every screen.
- Show `showConfirmDialog` before destructive or status-changing actions, followed by `showAppSnack`.
- Keep chart tooltips, legends, and colors compatible with both light and dark themes.

## 5. Verification Checklist (After Every Change)
Run from `wa_crm_mobile/`:
1. `dart run build_runner build` (full run — do NOT use `-      -build-filter`).
2. `flutter analyze <changed paths>` — must be **0 errors, 0 warnings**.
3. `flutter test <relevant test paths>` — all tests must pass.
4. Confirm every non-generated `.dart` file touched is **< 800 lines**.
