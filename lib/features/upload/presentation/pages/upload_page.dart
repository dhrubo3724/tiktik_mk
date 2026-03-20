import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../bloc/upload_bloc.dart';
import '../bloc/upload_event.dart';
import '../bloc/upload_state.dart';

class UploadPage extends StatefulWidget {
  const UploadPage({super.key});

  @override
  State<UploadPage> createState() => _UploadPageState();
}

class _UploadPageState extends State<UploadPage> {
  final TextEditingController _captionCtrl = TextEditingController();
  final TextEditingController _hashtagCtrl = TextEditingController();
  final List<String> _selectedHashtags = [];

  final List<String> _suggestedTags = [
    '#fyp',
    '#viral',
    '#trending',
    '#dance',
    '#comedy',
    '#food',
    '#travel',
    '#fitness',
    '#art',
    '#music',
  ];

  @override
  void dispose() {
    _captionCtrl.dispose();
    _hashtagCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickVideo(BuildContext context) async {
    try {
      final picker = ImagePicker();
      final video = await picker.pickVideo(source: ImageSource.gallery);
      if (video != null && context.mounted) {
        context.read<UploadBloc>().add(SelectVideoEvent(video.path));
      }
    } catch (_) {
      // Simulate pick in demo mode
      if (context.mounted) {
        context
            .read<UploadBloc>()
            .add(const SelectVideoEvent('/demo/sample_video.mp4'));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<UploadBloc, UploadState>(
      listener: (context, state) {
        if (state.status == UploadStatus.success) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Video posted successfully! 🎉'),
              backgroundColor: AppColors.success,
              duration: Duration(seconds: 3),
            ),
          );
          context.read<UploadBloc>().add(const ResetUploadEvent());
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          title: const Text('New video', style: AppTextStyles.headlineMedium),
          leading: IconButton(
            icon: const Icon(Icons.close, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: BlocBuilder<UploadBloc, UploadState>(
          builder: (context, state) {
            if (state.status == UploadStatus.uploading) {
              return _buildUploading(state);
            }
            return _buildForm(context, state);
          },
        ),
      ),
    );
  }

  Widget _buildForm(BuildContext context, UploadState state) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Video picker
          Center(
            child: GestureDetector(
              onTap: () => _pickVideo(context),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 200,
                height: 280,
                decoration: BoxDecoration(
                  color: AppColors.backgroundCard,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: state.videoPath != null
                        ? AppColors.primary
                        : AppColors.border,
                    width: state.videoPath != null ? 2 : 1,
                  ),
                ),
                child: state.videoPath != null
                    ? Stack(
                        fit: StackFit.expand,
                        children: [
                          const Center(
                            child: Icon(Icons.play_circle_fill,
                                color: AppColors.primary, size: 64),
                          ),
                          Positioned(
                            bottom: 8,
                            left: 0,
                            right: 0,
                            child: Center(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.black54,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: const Text('Video selected ✓',
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 12)),
                              ),
                            ),
                          ),
                        ],
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.video_call_outlined,
                              color: AppColors.textSecondary, size: 56),
                          const SizedBox(height: 12),
                          const Text('Select video',
                              style: AppTextStyles.bodyMedium),
                          const SizedBox(height: 6),
                          const Text('From gallery',
                              style: AppTextStyles.bodySmall),
                        ],
                      ),
              ),
            ).animate().fadeIn(duration: 300.ms).scale(
                begin: const Offset(0.95, 0.95), end: const Offset(1, 1)),
          ),
          const SizedBox(height: 28),

          // Caption
          const Text('Caption', style: AppTextStyles.headlineSmall),
          const SizedBox(height: 10),
          Container(
            decoration: BoxDecoration(
              color: AppColors.backgroundCard,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border),
            ),
            child: TextField(
              controller: _captionCtrl,
              style: AppTextStyles.bodyMedium,
              maxLines: 4,
              maxLength: 300,
              onChanged: (v) =>
                  context.read<UploadBloc>().add(SetCaptionEvent(v)),
              decoration: const InputDecoration(
                hintText: 'Write a caption for your video...',
                hintStyle: TextStyle(color: AppColors.textHint),
                border: InputBorder.none,
                contentPadding: EdgeInsets.all(14),
                counterStyle:
                    TextStyle(color: AppColors.textSecondary, fontSize: 11),
              ),
            ),
          ).animate().fadeIn(delay: 100.ms),
          const SizedBox(height: 24),

          // Hashtags
          const Text('Add hashtags', style: AppTextStyles.headlineSmall),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _suggestedTags.map((tag) {
              final selected = _selectedHashtags.contains(tag);
              return GestureDetector(
                onTap: () {
                  setState(() {
                    if (selected) {
                      _selectedHashtags.remove(tag);
                    } else {
                      _selectedHashtags.add(tag);
                    }
                    context
                        .read<UploadBloc>()
                        .add(SelectHashtagsEvent(List.from(_selectedHashtags)));
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color:
                        selected ? AppColors.primary : AppColors.backgroundCard,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: selected ? AppColors.primary : AppColors.border,
                    ),
                  ),
                  child: Text(tag,
                      style: TextStyle(
                        color: selected ? Colors.white : Colors.white70,
                        fontSize: 13,
                        fontWeight:
                            selected ? FontWeight.w600 : FontWeight.w400,
                      )),
                ),
              );
            }).toList(),
          ).animate().fadeIn(delay: 200.ms),
          const SizedBox(height: 24),

          // Settings Row
          _buildToggleRow(Icons.comment_outlined, 'Allow comments', true),
          const SizedBox(height: 12),
          _buildToggleRow(Icons.share_outlined, 'Allow sharing', true),
          const SizedBox(height: 12),
          _buildToggleRow(Icons.public_outlined, 'Public video', true),
          const SizedBox(height: 36),

          // Post Button
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: state.videoPath != null
                  ? () => context.read<UploadBloc>().add(const PostVideoEvent())
                  : null,
              child: const Text('Post',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            ),
          ).animate().fadeIn(delay: 300.ms),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Save as draft',
                  style: TextStyle(color: Colors.white70)),
            ),
          ).animate().fadeIn(delay: 350.ms),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildToggleRow(IconData icon, String label, bool value) {
    return Row(
      children: [
        Icon(icon, color: AppColors.textSecondary, size: 22),
        const SizedBox(width: 12),
        Expanded(child: Text(label, style: AppTextStyles.bodyMedium)),
        Switch(
          value: value,
          onChanged: (_) {},
          activeTrackColor: AppColors.primary,
        ),
      ],
    );
  }

  Widget _buildUploading(UploadState state) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primary, width: 3),
              ),
              child: Center(
                child: Text(
                  '${(state.uploadProgress * 100).toInt()}%',
                  style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppColors.primary),
                ),
              ),
            ).animate().scale(),
            const SizedBox(height: 24),
            LinearProgressIndicator(
              value: state.uploadProgress,
              backgroundColor: AppColors.backgroundCard,
              valueColor:
                  const AlwaysStoppedAnimation<Color>(AppColors.primary),
              minHeight: 4,
              borderRadius: BorderRadius.circular(2),
            ),
            const SizedBox(height: 20),
            const Text('Uploading your video...',
                style: AppTextStyles.bodyLarge),
            const SizedBox(height: 8),
            const Text('This may take a moment',
                style: AppTextStyles.bodySmall),
          ],
        ),
      ),
    );
  }
}
