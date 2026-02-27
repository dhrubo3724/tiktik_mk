import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../bloc/profile_bloc.dart';
import '../bloc/profile_event.dart';
import '../bloc/profile_state.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _displayNameCtrl = TextEditingController();
  final _bioCtrl = TextEditingController();
  final _websiteCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    final user = context.read<ProfileBloc>().state.user;
    if (user != null) {
      _displayNameCtrl.text = user.displayName;
      _bioCtrl.text = user.bio ?? '';
      _websiteCtrl.text = user.website ?? '';
    }
  }

  @override
  void dispose() {
    _displayNameCtrl.dispose();
    _bioCtrl.dispose();
    _websiteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileBloc, ProfileState>(
      listener: (context, state) {
        if (state.status == ProfileStatus.success) {
          Navigator.pop(context);
        }
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          title:
              const Text('Edit profile', style: AppTextStyles.headlineMedium),
          leading: TextButton(
            onPressed: () => Navigator.pop(context),
            child:
                const Text('Cancel', style: TextStyle(color: Colors.white70)),
          ),
          leadingWidth: 72,
          actions: [
            TextButton(
              onPressed: () {
                context.read<ProfileBloc>().add(UpdateProfileEvent(
                      displayName: _displayNameCtrl.text.trim(),
                      bio: _bioCtrl.text.trim(),
                      website: _websiteCtrl.text.trim(),
                    ));
              },
              child: const Text('Save',
                  style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                      fontSize: 15)),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Avatar change
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 44,
                      backgroundColor: AppColors.backgroundCard,
                      backgroundImage: NetworkImage(
                        context.read<ProfileBloc>().state.user?.avatarUrl ??
                            'https://i.pravatar.cc/150?img=5',
                      ),
                    ),
                    Positioned(
                      bottom: 2,
                      right: 2,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                            color: AppColors.primary, shape: BoxShape.circle),
                        child: const Icon(Icons.camera_alt,
                            color: Colors.white, size: 14),
                      ),
                    ),
                  ],
                ),
              ).animate().scale(duration: 300.ms),
              const SizedBox(height: 8),
              const Text('Change photo',
                  style: TextStyle(color: AppColors.primary, fontSize: 13)),
              const SizedBox(height: 32),

              _buildField('Display name', _displayNameCtrl, 'Your name', 0),
              const Divider(height: 32),
              _buildField('Bio', _bioCtrl, 'Tell the world about yourself', 100,
                  maxLines: 3),
              const Divider(height: 32),
              _buildField('Website', _websiteCtrl, 'https://', 200),
              const Divider(height: 32),

              // Read-only fields
              _buildReadOnlyField('Username',
                  context.read<ProfileBloc>().state.user?.username ?? ''),
              const Divider(),
              _buildReadOnlyField('Email', 'Hidden for privacy'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(
      String label, TextEditingController ctrl, String hint, int delay,
      {int maxLines = 1}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 100,
          child: Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text(label,
                style: AppTextStyles.bodySmall
                    .copyWith(color: AppColors.textSecondary)),
          ),
        ),
        Expanded(
          child: TextField(
            controller: ctrl,
            style: AppTextStyles.bodyMedium,
            maxLines: maxLines,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: AppColors.textHint),
              border: InputBorder.none,
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
            ),
          ).animate().fadeIn(delay: Duration(milliseconds: delay)),
        ),
      ],
    );
  }

  Widget _buildReadOnlyField(String label, String value) {
    return Row(
      children: [
        SizedBox(
          width: 100,
          child: Text(label,
              style: AppTextStyles.bodySmall
                  .copyWith(color: AppColors.textSecondary)),
        ),
        Text(value,
            style: AppTextStyles.bodyMedium
                .copyWith(color: AppColors.textSecondary)),
      ],
    );
  }
}
