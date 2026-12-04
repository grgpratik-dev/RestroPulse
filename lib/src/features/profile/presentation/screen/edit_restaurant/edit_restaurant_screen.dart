import 'package:restropulse/src/core/shared/helpers/show_toast.dart';
import 'package:restropulse/src/core/shared/enums/enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restropulse/src/app/di/dependency_injection.dart';
import 'package:restropulse/src/core/shared/blocs/image_picker/image_picker_bloc.dart';
import 'package:restropulse/src/core/shared/widgets/app_image_picker_bottom_sheet.dart';
import 'package:restropulse/src/core/shared/widgets/app_text_form_field.dart';

import 'package:restropulse/src/core/theme/app_colors.dart';
import 'package:restropulse/src/core/theme/app_spacing.dart';
import 'package:restropulse/src/features/profile/presentation/widgets/profile_form_widgets.dart';

class EditRestaurantScreen extends StatelessWidget {
  const EditRestaurantScreen({this.onSaved, super.key});

  final VoidCallback? onSaved;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ImagePickerBloc>(),
      child: _EditRestaurantForm(onSaved: onSaved),
    );
  }
}

class _EditRestaurantForm extends StatefulWidget {
  const _EditRestaurantForm({this.onSaved});

  final VoidCallback? onSaved;

  @override
  State<_EditRestaurantForm> createState() => _EditRestaurantFormState();
}

class _EditRestaurantFormState extends State<_EditRestaurantForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _addressController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: 'Boys to Serve');
    _phoneController = TextEditingController(text: '+977 9800000000');
    _addressController = TextEditingController(text: 'Lakeside Road');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Edit Restaurant',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        backgroundColor: AppColors.background,
        scrolledUnderElevation: 0,
      ),
      body: SafeArea(
        top: false,
        child: Form(
          key: _formKey,
          child: ListView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.spaceMd,
              AppSpacing.spaceSm,
              AppSpacing.spaceMd,
              AppSpacing.space2xl,
            ),
            children: [
              ProfileImageEditor(
                label: 'Change restaurant logo',
                isRestaurant: true,
                onTap: () => showAppImagePickerBottomSheet(
                  context,
                  title: 'Change restaurant logo',
                  maxWidth: 1200,
                  imageQuality: 85,
                ),
              ),
              const SizedBox(height: AppSpacing.spaceXl),
              ProfileFormSection(
                title: 'Restaurant details',
                description:
                    'This information identifies the restaurant throughout RestroPulse.',
                children: [
                  AppTextFormField(
                    labelText: 'Restaurant name',
                    key: const ValueKey('edit-restaurant-name-field'),
                    controller: _nameController,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.organizationName],

                    validator: _required('Enter the restaurant name'),
                  ),
                  const SizedBox(height: AppSpacing.spaceMd),
                  AppTextFormField(
                    labelText: 'Business phone',
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.telephoneNumber],

                    validator: _required('Enter the business phone number'),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.spaceXl),
              ProfileFormSection(
                title: 'Location',
                description:
                    'Used to identify this restaurant to members and viewers.',
                children: [
                  AppTextFormField(
                    labelText: 'Address',
                    hintText: 'Street, area and city',
                    key: const ValueKey('edit-restaurant-location-field'),
                    controller: _addressController,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.done,
                    validator: _required('Enter the restaurant address'),
                    onFieldSubmitted: (_) => _save(),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.spaceXl),
              SizedBox(
                height: 52,
                child: FilledButton(
                  key: const ValueKey('save-restaurant-button'),
                  onPressed: _save,
                  child: const Text('Save restaurant'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  FormFieldValidator<String> _required(String message) => (value) {
    if (value == null || value.trim().isEmpty) return message;
    return null;
  };

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    widget.onSaved?.call();
    showToast(
      context,
      message: 'Restaurant details updated.',
      type: ToastType.success,
    );
  }
}
