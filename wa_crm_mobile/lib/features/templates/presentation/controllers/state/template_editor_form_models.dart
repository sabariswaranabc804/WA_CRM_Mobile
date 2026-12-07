import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template.dart';

class EditableTemplateVariable {
  final int index;
  final TextEditingController nameCtrl;
  final TextEditingController sampleCtrl;

  EditableTemplateVariable({
    required this.index,
    required String name,
    required String sample,
  })  : nameCtrl = TextEditingController(text: name),
        sampleCtrl = TextEditingController(text: sample);

  void dispose() {
    nameCtrl.dispose();
    sampleCtrl.dispose();
  }
}

class EditableTemplateButton {
  String type;
  final TextEditingController textCtrl;
  final TextEditingController urlCtrl;
  final TextEditingController urlExampleCtrl;
  final TextEditingController phoneCtrl;
  final TextEditingController copyCodeCtrl;
  String? flowId;
  String flowAction;
  final TextEditingController navigateScreenCtrl;

  EditableTemplateButton({
    required this.type,
    String text = '',
    String url = '',
    String urlExample = '',
    String phone = '',
    String copyCode = '',
    this.flowId,
    this.flowAction = 'navigate',
    String navigateScreen = '',
  })  : textCtrl = TextEditingController(text: text),
        urlCtrl = TextEditingController(text: url),
        urlExampleCtrl = TextEditingController(text: urlExample),
        phoneCtrl = TextEditingController(text: phone),
        copyCodeCtrl = TextEditingController(text: copyCode),
        navigateScreenCtrl = TextEditingController(text: navigateScreen);

  factory EditableTemplateButton.fromModel(TemplateButton b) =>
      EditableTemplateButton(
        type: b.upperType,
        text: b.text,
        url: b.url ?? '',
        urlExample: b.urlExample ?? '',
        phone: b.phoneNumber ?? '',
        copyCode: b.example ?? '',
        flowId: b.flowId,
        flowAction: b.flowAction ?? 'navigate',
        navigateScreen: b.navigateScreen ?? '',
      );

  TemplateButton toModel() => TemplateButton(
        type: type,
        text: textCtrl.text.trim(),
        url: type == 'URL' ? urlCtrl.text.trim() : null,
        urlExample: type == 'URL' ? urlExampleCtrl.text.trim() : null,
        phoneNumber: type == 'PHONE_NUMBER' ? phoneCtrl.text.trim() : null,
        example: type == 'COPY_CODE' ? copyCodeCtrl.text.trim() : null,
        flowId: type == 'FLOW' ? flowId : null,
        flowAction: type == 'FLOW' ? flowAction : null,
        navigateScreen: type == 'FLOW' ? navigateScreenCtrl.text.trim() : null,
      );

  void dispose() {
    textCtrl.dispose();
    urlCtrl.dispose();
    urlExampleCtrl.dispose();
    phoneCtrl.dispose();
    copyCodeCtrl.dispose();
    navigateScreenCtrl.dispose();
  }
}
