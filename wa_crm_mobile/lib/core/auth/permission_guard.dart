import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/features/auth/presentation/controllers/auth_controller.dart';

/// Checks if the currently authenticated user has the given [permission].
///
/// Returns `true` if:
/// - The user has the 'admin' or 'super_admin' role (Admin Bypass), OR
/// - The user's direct permissions list contains [permission], OR
/// - The user's role_permissions list contains [permission].
bool can(WidgetRef ref, String permission) {
  final authState = ref.watch(authControllerProvider);
  final user = authState.authModel?.data.user;
  if (user == null) return false;

  // Admin bypass
  final roles = user.roles.map((r) => r.toLowerCase()).toList();
  if (roles.contains('admin') || roles.contains('super_admin')) {
    return true;
  }

  if (user.permissions.contains(permission)) return true;
  if (user.rolePermissions.contains(permission)) return true;

  return false;
}

/// Checks if the user has ANY of the specified [permissions].
bool canAny(WidgetRef ref, List<String> permissions) {
  return permissions.any((p) => can(ref, p));
}

/// Check permission from a Riverpod [Ref] (for controllers and providers).
bool canWithRef(Ref ref, String permission) {
  final authState = ref.read(authControllerProvider);
  final user = authState.authModel?.data.user;
  if (user == null) return false;

  final roles = user.roles.map((r) => r.toLowerCase()).toList();
  if (roles.contains('admin') || roles.contains('super_admin')) {
    return true;
  }

  if (user.permissions.contains(permission)) return true;
  if (user.rolePermissions.contains(permission)) return true;

  return false;
}

/// Reusable permission gating widget that conditionally renders [child].
/// If the user does not hold [permission], [fallback] (default empty) is rendered.
class PermissionGate extends ConsumerWidget {
  final String permission;
  final Widget child;
  final Widget fallback;

  const PermissionGate({
    super.key,
    required this.permission,
    required this.child,
    this.fallback = const SizedBox.shrink(),
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasAccess = can(ref, permission);
    return hasAccess ? child : fallback;
  }
}

/// Reusable permission gating widget that renders [child] if the user holds
/// ANY of [permissions], otherwise renders [fallback].
class PermissionAnyGate extends ConsumerWidget {
  final List<String> permissions;
  final Widget child;
  final Widget fallback;

  const PermissionAnyGate({
    super.key,
    required this.permissions,
    required this.child,
    this.fallback = const SizedBox.shrink(),
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasAccess = canAny(ref, permissions);
    return hasAccess ? child : fallback;
  }
}
