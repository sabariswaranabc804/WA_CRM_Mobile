import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/utils/validator.dart';
import 'package:wa_crm_mobile/features/settings/data/settings_repository.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class ChangePasswordSheet extends ConsumerStatefulWidget {
  const ChangePasswordSheet({super.key});

  @override
  ConsumerState<ChangePasswordSheet> createState() => _ChangePasswordSheetState();
}

class _ChangePasswordSheetState extends ConsumerState<ChangePasswordSheet> {
  final _formKey = GlobalKey<FormState>();
  final _oldPassController = TextEditingController();
  final _newPassController = TextEditingController();
  final _confirmPassController = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _oldPassController.dispose();
    _newPassController.dispose();
    _confirmPassController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_formKey.currentState?.validate() != true || _saving) return;

    if (_newPassController.text != _confirmPassController.text) {
      showAppSnack(context, 'New passwords do not match', isError: true);
      return;
    }

    setState(() => _saving = true);

    try {
      final repo = ref.read(settingsRepositoryProvider);
      await repo.changePassword(
        oldPassword: _oldPassController.text,
        newPassword: _newPassController.text,
      );

      if (!mounted) return;
      showAppSnack(context, 'Password updated successfully');
      Navigator.of(context).pop();
    } catch (e) {
      if (!mounted) return;
      showAppSnack(context, 'Failed to change password: $e', isError: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.xl),
        decoration: BoxDecoration(
          color: AppColors.surface(context),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
        ),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Change Password',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                AppInput(
                  controller: _oldPassController,
                  label: 'Current Password',
                  isPassword: true,
                  validator: Validators.password,
                ),
                const SizedBox(height: AppSpacing.md),
                AppInput(
                  controller: _newPassController,
                  label: 'New Password',
                  isPassword: true,
                  validator: Validators.password,
                ),
                const SizedBox(height: AppSpacing.md),
                AppInput(
                  controller: _confirmPassController,
                  label: 'Confirm New Password',
                  isPassword: true,
                  validator: Validators.password,
                ),
                const SizedBox(height: AppSpacing.lg),
                AppButton(
                  label: 'Update Password',
                  isLoading: _saving,
                  onPressed: _submit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
