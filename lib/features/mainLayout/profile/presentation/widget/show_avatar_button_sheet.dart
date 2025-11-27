import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies/core/resources/colors_manager.dart';
import '../../../../../core/resources/assets_manager.dart';

class ShowAvatarButtonSheet extends StatelessWidget {
  final String currentSelectedAvatar;

  const ShowAvatarButtonSheet({
    super.key,
    required this.currentSelectedAvatar,
  });

  final List<String> avatarPaths = const [
    ImageAssets.profileImage1,
    ImageAssets.profileImage2,
    ImageAssets.profileImage3,
    ImageAssets.profileImage4,
    ImageAssets.profileImage5,
    ImageAssets.profileImage6,
    ImageAssets.profileImage7,
    ImageAssets.profileImage8,
    ImageAssets.profileImage9,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF121212),
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: const EdgeInsets.all(20),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 18,
                mainAxisSpacing: 18,
                childAspectRatio: 1,
              ),
              itemCount: avatarPaths.length,
              itemBuilder: (context, index) {
                final avatarPath = avatarPaths[index];
                final isSelected = avatarPath == currentSelectedAvatar;

                return GestureDetector(
                  onTap: () => Navigator.pop(context, avatarPath),
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: isSelected ? ColorsManager.yellow : Colors.transparent,
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                        color: ColorsManager.yellow,
                        width: 2,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      child: Image.asset(
                        avatarPath,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}