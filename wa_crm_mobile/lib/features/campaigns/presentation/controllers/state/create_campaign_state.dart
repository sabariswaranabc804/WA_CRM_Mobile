import 'package:wa_crm_mobile/features/campaigns/domain/models/campaign_template.dart';
import 'package:wa_crm_mobile/features/settings/domain/models/channel_account.dart';

class CreateCampaignState {
  final String channel;
  final List<CampaignTemplateOption> templates;
  final bool loadingTemplates;
  final String? templatesError;
  final List<ChannelAccount> accounts;
  final bool loadingAccounts;
  final String? accountsError;
  final ChannelAccount? selectedAccount;
  final bool isSubmitting;

  const CreateCampaignState({
    this.channel = 'whatsapp',
    this.templates = const [],
    this.loadingTemplates = false,
    this.templatesError,
    this.accounts = const [],
    this.loadingAccounts = false,
    this.accountsError,
    this.selectedAccount,
    this.isSubmitting = false,
  });

  CreateCampaignState copyWith({
    String? channel,
    List<CampaignTemplateOption>? templates,
    bool? loadingTemplates,
    String? templatesError,
    bool clearTemplatesError = false,
    List<ChannelAccount>? accounts,
    bool? loadingAccounts,
    String? accountsError,
    bool clearAccountsError = false,
    ChannelAccount? selectedAccount,
    bool clearSelectedAccount = false,
    bool? isSubmitting,
  }) {
    return CreateCampaignState(
      channel: channel ?? this.channel,
      templates: templates ?? this.templates,
      loadingTemplates: loadingTemplates ?? this.loadingTemplates,
      templatesError:
          clearTemplatesError ? null : (templatesError ?? this.templatesError),
      accounts: accounts ?? this.accounts,
      loadingAccounts: loadingAccounts ?? this.loadingAccounts,
      accountsError:
          clearAccountsError ? null : (accountsError ?? this.accountsError),
      selectedAccount: clearSelectedAccount
          ? null
          : (selectedAccount ?? this.selectedAccount),
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }
}
