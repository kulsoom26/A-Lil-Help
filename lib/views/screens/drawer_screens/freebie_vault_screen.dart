import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:mental_h_app/utils/app_colors.dart';
import 'package:mental_h_app/utils/app_styles.dart';
import 'package:mental_h_app/views/screens/drawer_screens/controller/drawer_screen_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../custom_widgets/custom_button.dart';
import '../../custom_widgets/custom_header.dart';
import 'package:permission_handler/permission_handler.dart';

class InformationScreen extends GetView<DrawerScreensController> {
  const InformationScreen({super.key});

  Future<void> _showImageDialog(BuildContext context, String imagePath) async {
    final ByteData data = await rootBundle.load(imagePath);
    final List<int> bytes = data.buffer.asUint8List();
    final Uint8List imageBytes = Uint8List.fromList(bytes);
    final String fileName = imagePath.split('/').last;

    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                  ),
                  SizedBox(height: 15.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: CustomButton(
                        title: "Save",
                        bgColor: kSecondaryColor,
                        width: double.infinity,
                        height: 43.h,
                        onTap: () {
                          Navigator.of(context).pop();
                        }
                        // () async {
                        //   if (await _requestPermission()) {
                        //     final result = await _saveImage(imageBytes, fileName);
                        //     Get.back();
                        //     if (result) {
                        //       Get.snackbar("Success", "Image saved to gallery");
                        //     } else {
                        //       Get.snackbar("Error", "Failed to save image.");
                        //     }
                        //   } else {
                        //     Get.snackbar(
                        //         "Error", "Permission denied to save image.");
                        //   }
                        // },
                        ),
                  ),
                  SizedBox(height: 15.h),
                ],
              ),
              Positioned(
                top: -20.0,
                right: -20.0,
                child: CircleAvatar(
                  backgroundColor: kSecondaryColor,
                  child: IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<bool> _requestPermission() async {
    var storageStatus = await Permission.storage.request();

    if (storageStatus.isGranted) {
      return true;
    } else if (storageStatus.isDenied || storageStatus.isRestricted) {
      var photosStatus = await Permission.photos.request();

      if (photosStatus.isGranted) {
        return true;
      } else if (photosStatus.isPermanentlyDenied) {
        Get.snackbar(
          "Permission Required",
          "Please enable photo access in settings to save images.",
        );
        return false;
      }
    } else if (storageStatus.isPermanentlyDenied) {
      Get.snackbar(
        "Permission Required",
        "Please enable storage access in settings to save images.",
      );
      return false;
    }
    return false;
  }

  Future<bool> _saveImage(Uint8List imageBytes, String fileName) async {
    try {
      final AssetEntity assetEntity = await PhotoManager.editor.saveImage(
        imageBytes,
        filename: fileName,
      );
      return assetEntity != null;
    } catch (e) {
      print('Error saving image: $e');
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final ScrollController scrollController = ScrollController();

    return Scaffold(
      appBar: CustomAppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Freebie Vault',
              style: AppStyles.appbarTextStyle(),
            ),
          ],
        ),
        showBackButton: true,
      ),
      backgroundColor: kPrimaryColor,
      body: Column(
        children: [
          SizedBox(height: 30.h),
          Expanded(
            child: RawScrollbar(
              controller: scrollController,
              thumbColor: Colors.black,
              trackColor: kPrimaryAccentColor,
              trackVisibility: true,
              radius: const Radius.circular(20.0),
              thickness: 6.0,
              thumbVisibility: true,
              padding: EdgeInsets.only(bottom: 12.h, right: 7.w),
              child: Padding(
                padding: EdgeInsets.only(left: 22.w, right: 9.w),
                child: GridView.builder(
                  controller: scrollController,
                  padding: EdgeInsets.only(right: 20.w),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 4,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.7,
                  ),
                  itemCount: controller.imageList.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () => _showImageDialog(
                          context, controller.imageList[index]),
                      child: Image.asset(
                        controller.imageList[index],
                        width: 200.w,
                        height: 148.h,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          SizedBox(height: 10.h),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 15.h),
        child: CustomButton(
          onTap: () {
            Get.back();
          },
          title: "Back",
          bgColor: kSecondaryColor,
          width: 349.w,
          height: 43.h,
        ),
      ),
    );
  }
}
