import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies/core/resources/colors_manager.dart';
import 'package:movies/core/widget/custom_elevated_button.dart';
import 'package:movies/core/widget/custom_text_field.dart';
import 'package:movies/features/mainLayout/profile/presentation/widget/show_avatar_button_sheet.dart';

class EditProfile extends StatefulWidget {
  final String currentAvatar;
  final String currentName;

  const EditProfile({
    super.key,
    required this.currentAvatar,
    required this.currentName,
  });

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  late String selectedAvatar;
  late TextEditingController nameController;

  @override
  void initState() {
    super.initState();
    selectedAvatar = widget.currentAvatar;
    nameController = TextEditingController(text: widget.currentName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pick Avatar"), centerTitle: true),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 30.h),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: GestureDetector(
                  onTap: _showAvatarBottomSheet,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(59.r),
                    child: Image.asset(
                      selectedAvatar,
                      width: 118.w,
                      height: 118.h,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 40.h),
              SizedBox(
                height: 60.h,
                child: CustomTextField(
                  controller: nameController,
                  hint: "name",
                  prefixIcon: const Icon(
                    Icons.person_2_rounded,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(height: 15.h),
              SizedBox(
                height: 60.h,
                child: CustomTextField(
                  hint: "+200000000",
                  prefixIcon: const Icon(
                    Icons.phone_rounded,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(height: 18.h),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {},
                    child: Text(
                      "Reset Password?",
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 300.h),
              SizedBox(
                height: 55.h,
                child: CustomElevatedButton(
                  onPressed: () {},
                  backgroundColor: ColorsManager.red,
                  text: "Delete Account",
                  fontsColor: ColorsManager.white,
                ),
              ),
              SizedBox(height: 10.h),
              SizedBox(
                height: 55.h,
                child: CustomElevatedButton(
                  onPressed: _save,
                  backgroundColor: ColorsManager.yellow,
                  text: "Update Data",
                  fontsColor: ColorsManager.black,
                ),
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showAvatarBottomSheet() async {
    final result = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) =>
          ShowAvatarButtonSheet(currentSelectedAvatar: selectedAvatar),
    );
    if (result != null) {
      setState(() => selectedAvatar = result);
    }
  }

  void _save() {
    Navigator.pop(context, {
      'avatar': selectedAvatar,
      'name': nameController.text.trim().isEmpty
          ? widget.currentName
          : nameController.text.trim(),
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }
}
