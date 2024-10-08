import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_app/core/theme/app_pallete.dart';
import 'package:music_app/core/utils.dart';
import 'package:music_app/core/widgets/custom_field.dart';
import 'package:music_app/core/widgets/loader.dart';
import 'package:music_app/features/home/view/widgets/audio_wave.dart';
import 'package:music_app/features/home/viewmodel/home_viewmodel.dart';

class UploadSongPage extends ConsumerStatefulWidget {
  const UploadSongPage({super.key});

  @override
  ConsumerState<UploadSongPage> createState() => _UploadSongPageState();
}

class _UploadSongPageState extends ConsumerState<UploadSongPage> {
  final artistController = TextEditingController();
  final songNameController = TextEditingController();

  Color selectedColor = Pallete.cardColor;
  File? selectedAudio;
  File? selectedImage;

  final _formKey = GlobalKey<FormState>();

  void selectAudio() async {
    final audio = await pickAudio();
    if (audio != null) {
      setState(() {
        selectedAudio = audio;
      });
    }
  }

  void selectImage() async {
    final image = await pickImage();
    if (image != null) {
      setState(() {
        selectedImage = image;
      });
    }
  }

  @override
  void dispose() {
    artistController.dispose();
    songNameController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(homeViewmodelProvider).isLoading;
    ref.listen(
      homeViewmodelProvider,
      (_, next) => next.when(
        data: (data) => showSnackBar(context, 'Song uploaded successfuly'),
        error: (e, stackTrace) => showSnackBar(context, e.toString()),
        loading: () {},
      ),
    );
    return Scaffold(
      appBar: AppBar(
        title: const Text('Upload Song'),
        actions: [
          isLoading
              ? Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: SizedBox(
                    width: 30,
                    height: 30,
                    child: Loader(),
                  ),
                )
              : IconButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate() &&
                        selectedImage != null &&
                        selectedAudio != null) {
                      ref.read(homeViewmodelProvider.notifier).uploadSong(
                          selectedAudio: selectedAudio!,
                          selectedImage: selectedImage!,
                          songName: songNameController.text,
                          artist: artistController.text,
                          color: selectedColor);
                    } else {
                      showSnackBar(context, 'missing fields!');
                    }
                  },
                  icon: Icon(Icons.check))
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                GestureDetector(
                  onTap: selectImage,
                  child: selectedImage != null
                      ? SizedBox(
                          height: 150,
                          width: double.infinity,
                          child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.file(selectedImage!,
                                  fit: BoxFit.cover)))
                      : DottedBorder(
                          color: Pallete.borderColor,
                          dashPattern: const [10, 4],
                          radius: const Radius.circular(10),
                          borderType: BorderType.RRect,
                          strokeCap: StrokeCap.round,
                          child: const SizedBox(
                            width: double.infinity,
                            height: 150,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.folder_open, size: 40),
                                SizedBox(height: 15),
                                Text(
                                  'Select the thumbnail for your song',
                                  style: TextStyle(fontSize: 15),
                                ),
                              ],
                            ),
                          ),
                        ),
                ),
                const SizedBox(height: 40),
                selectedAudio != null
                    ? AudioWave(path: selectedAudio!.path)
                    : CustomField(
                        hint: 'Pick Song', readOnly: true, onTap: selectAudio),
                const SizedBox(height: 20),
                CustomField(hint: 'Artist', controller: artistController),
                const SizedBox(height: 20),
                CustomField(hint: 'Song Name', controller: songNameController),
                const SizedBox(height: 20),
                ColorPicker(
                  color: selectedColor,
                  pickersEnabled: const {
                    ColorPickerType.wheel: true,
                  },
                  onColorChanged: (Color color) {
                    setState(() {
                      selectedColor = color;
                    });
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
