import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/contacts/domain/models/contact.dart';
import 'package:wa_crm_mobile/features/contacts/domain/models/contact_params.dart';
import 'package:wa_crm_mobile/features/contacts/presentation/controllers/contacts_controller.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class ContactFormSheet extends ConsumerStatefulWidget {
  final Contact? contact;

  const ContactFormSheet({super.key, this.contact});

  @override
  ConsumerState<ContactFormSheet> createState() => _ContactFormSheetState();
}

class _ContactFormSheetState extends ConsumerState<ContactFormSheet> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _fullNameController;
  late final PhoneController _phoneController;
  late final TextEditingController _emailController;
  late final TextEditingController _instagramController;
  late final TextEditingController _customTagsController;

  bool _saving = false;
  late Set<String> _selectedTags;

  bool get isEditing => widget.contact != null;

  PhoneNumber _parseInitialPhone(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      return const PhoneNumber(isoCode: IsoCode.IN, nsn: '');
    }
    try {
      final candidate = trimmed.startsWith('+') ? trimmed : '+$trimmed';
      return PhoneNumber.parse(candidate);
    } catch (_) {
      try {
        return PhoneNumber.parse(trimmed, callerCountry: IsoCode.IN);
      } catch (_) {
        return const PhoneNumber(isoCode: IsoCode.IN, nsn: '');
      }
    }
  }

  @override
  void initState() {
    super.initState();
    final c = widget.contact;
    _fullNameController = TextEditingController(
      text: c == null ? '' : (c.fullName ?? c.name ?? ''),
    );
    final initialPhone = (c == null || c.isPhoneHidden || c.isPhoneMasked)
        ? const PhoneNumber(isoCode: IsoCode.IN, nsn: '')
        : _parseInitialPhone(c.phone);
    _phoneController = PhoneController(initialValue: initialPhone);
    _emailController = TextEditingController(
      text: (c == null || c.isEmailHidden) ? '' : (c.email ?? ''),
    );
    _instagramController = TextEditingController(
      text: c?.instagramHandle ?? '',
    );
    _selectedTags = Set<String>.from(c?.tags ?? const []);
    _customTagsController = TextEditingController();
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _instagramController.dispose();
    _customTagsController.dispose();
    super.dispose();
  }

  List<String> _collectTags() {
    final extra = _customTagsController.text
        .split(',')
        .map((t) => t.trim())
        .where((t) => t.isNotEmpty);
    return {..._selectedTags, ...extra}.toList();
  }

  Future<void> _submit() async {
    if (_formKey.currentState?.validate() != true || _saving) return;

    setState(() => _saving = true);

    try {
      final notifier = ref.read(contactsControllerProvider.notifier);
      final tags = _collectTags();

      if (isEditing) {
        final phoneVal = _phoneController.value;
        final rawPhone = phoneVal.nsn.trim().isEmpty
            ? ''
            : phoneVal.international;
        final rawEmail = _emailController.text.trim();
        final params = UpdateContactParams(
          fullName: _fullNameController.text.trim(),
          phone: (rawPhone.isEmpty ||
                  rawPhone.contains('•') ||
                  rawPhone.contains('*'))
              ? null
              : rawPhone,
          email: (rawEmail.contains('•') || rawEmail.contains('*'))
              ? null
              : rawEmail,
          instagramHandle: _instagramController.text.trim(),
          tags: tags,
        );
        await notifier.updateContact(widget.contact!.id, params);
        if (!mounted) return;
        showAppSnack(context, 'Contact updated successfully');
      } else {
        final phoneVal = _phoneController.value;
        final params = CreateContactParams(
          fullName: _fullNameController.text.trim(),
          phone: phoneVal.international,
          email: _emailController.text.trim().isEmpty
              ? null
              : _emailController.text.trim(),
          instagramHandle: _instagramController.text.trim().isEmpty
              ? null
              : _instagramController.text.trim(),
          tags: tags,
        );
        await notifier.createContact(params);
        if (!mounted) return;
        showAppSnack(context, 'Contact created successfully');
      }

      if (!mounted) return;
      Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      final msg = e is ApiException ? e.message : e.toString();
      showAppSnack(context, 'Failed to save contact: $msg', isError: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final availableTags = ref.watch(contactsControllerProvider).tags;
    final c = widget.contact;
    final isPhoneHidden = c?.isPhoneHidden ?? false;
    final isEmailHidden = c?.isEmailHidden ?? false;
    final isPhoneMasked = c?.isPhoneMasked ?? false;
    final isEmailMasked = c?.isEmailMasked ?? false;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.xl),
        decoration: BoxDecoration(
          color: AppColors.surface(context),
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppRadius.xl),
          ),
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
                    Text(
                      isEditing ? 'Edit Contact' : 'Create Contact',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                AppInput(
                  controller: _fullNameController,
                  label: 'Full Name',
                  prefixIcon: Icons.person_outline,
                  textInputAction: TextInputAction.next,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Full name is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.md),
                PhoneFormField(
                  controller: _phoneController,
                  countrySelectorNavigator:
                      const CountrySelectorNavigator.modalBottomSheet(),
                  isCountrySelectionEnabled: true,
                  isCountryButtonPersistent: true,
                  countryButtonStyle: const CountryButtonStyle(
                    showFlag: true,
                    showDialCode: true,
                    showIsoCode: false,
                  ),
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    labelText: 'Phone Number',
                    helperText: isPhoneHidden
                        ? 'Hidden for your role — leave blank to keep current value'
                        : (isPhoneMasked
                            ? 'Masked for security — type a new number to update'
                            : null),
                    filled: true,
                    fillColor: AppColors.surface(context),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      borderSide: BorderSide(color: AppColors.border(context)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      borderSide: BorderSide(color: AppColors.border(context)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      borderSide: BorderSide(
                        color: AppColors.accent(context),
                        width: 1.5,
                      ),
                    ),
                  ),
                  validator: PhoneValidator.compose([
                    if (!isEditing) PhoneValidator.required(context),
                    if (!isEditing) PhoneValidator.validMobile(context),
                    if (isEditing)
                      (PhoneNumber? value) {
                        if (value == null || value.nsn.trim().isEmpty) {
                          return null;
                        }
                        if (!value.isValid(type: PhoneNumberType.mobile) &&
                            !value.isValid()) {
                          return 'Enter a valid phone number';
                        }
                        return null;
                      },
                  ]),
                ),
                const SizedBox(height: AppSpacing.md),
                AppInput(
                  controller: _emailController,
                  label: 'Email Address (Optional)',
                  prefixIcon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  helperText: isEmailHidden
                      ? 'Hidden for your role — leave blank to keep current value'
                      : (isEmailMasked ? 'Masked for security.' : null),
                ),
                const SizedBox(height: AppSpacing.md),
                AppInput(
                  controller: _instagramController,
                  label: 'Instagram Handle (Optional)',
                  prefixIcon: Icons.alternate_email_rounded,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: AppSpacing.lg),
                if (availableTags.isNotEmpty) ...[
                  const Text(
                    'Tags',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: availableTags.map((t) {
                      final selected = _selectedTags.contains(t.name);
                      return FilterChip(
                        label: Text(t.name),
                        selected: selected,
                        onSelected: (val) {
                          setState(() {
                            if (val) {
                              _selectedTags.add(t.name);
                            } else {
                              _selectedTags.remove(t.name);
                            }
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
                AppInput(
                  controller: _customTagsController,
                  label: 'Add New Tags (comma separated)',
                  prefixIcon: Icons.label_outline_rounded,
                  hint: 'e.g. leads, vip',
                ),
                const SizedBox(height: AppSpacing.xl),
                AppButton(
                  label: isEditing ? 'Save Changes' : 'Save Contact',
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
