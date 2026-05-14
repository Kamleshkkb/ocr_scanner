import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:orc_project/models/cardDetails.dart';
import 'package:orc_project/models/passbookDetails.dart';
import 'package:orc_project/screens/card_details_ui.dart';
import 'package:orc_project/screens/passbook_details.dart';
import 'package:orc_project/screens/picker_option_widget.dart';
import 'package:orc_project/utils/helper.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String _extractedText = '';
  bool isClickCard = false;
  bool isLoading = false;
  CardDetails? cardDetails;
  PassbookDetails? passbookDetails;
  String? imagePath;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter OCR')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Text('Select a Option', style: TextStyle(fontSize: 22.0)),
            const SizedBox(height: 10.0),
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 10.0,
                horizontal: 20.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  PickerOptionWidget(
                    label: 'Scan Card Details',
                    color: Colors.blueAccent,
                  
                    onTap: () async{
                      setState(() {
                        isClickCard = true;
                        isLoading = true;
                      });
                          await _processImageExtractText(imageSource: ImageSource.camera);
        
                      setState(() {
                        isLoading = false;
                      });
                    },
                  ),
                  const SizedBox(width: 10.0),
                  PickerOptionWidget(
                    label: 'Scan Passbook Details',
                    color: Colors.redAccent,
                  
                    onTap: () async {
                      setState(() {
                        isClickCard = false;
                        isLoading = true;
                      });
                      await _processImageExtractText(
                        imageSource: ImageSource.camera,
                      );
        
                      setState(() {
                        isLoading = false;
                      });
                    },
                  ),
                ],
              ),
            ),
        
            imagePath != null ? Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image(image: FileImage(File(imagePath!))),
            ):SizedBox(),
        
            isLoading ? Center(child: CircularProgressIndicator()) : SizedBox(),
        
           (cardDetails == null && isClickCard) || (passbookDetails == null && !isClickCard) ? SizedBox():isClickCard
                ? SizedBox(
                  width: size.width,
                  child: CardDetailsWidget(
                      cardNumber: cardDetails?.cardNumber ?? "N/A",
                      expiryDate: cardDetails?.validDate ?? "N/A",
                      cardHolderName: cardDetails?.cardHolderName ?? "N/A",
                    ),
                )
                : Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    width: size.width,
                    child: PassbookDetailsWidget(
                        accountNumber: passbookDetails?.accountNumber ?? "N/A",
                        accountHolderName:
                            passbookDetails?.accountHolderName ?? "N/A",
                        ifscCode: passbookDetails?.ifscCode ?? "N/A",
                      ),
                  ),
                ),
          ],
        ),
      ),
    );
  }

  Future<File?> _pickerImage({required ImageSource source}) async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: source);
    if (image != null) {
      return File(image.path);
    }
    return null;
  }

  Future<CroppedFile?> _cropImage({required File imageFile}) async {
    CroppedFile? croppedfile = await ImageCropper().cropImage(
      sourcePath: imageFile.path,
      uiSettings: [
        AndroidUiSettings(
          aspectRatioPresets: [
            CropAspectRatioPreset.square,
            CropAspectRatioPreset.ratio3x2,
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.ratio4x3,
            CropAspectRatioPreset.ratio16x9,
          ],
        ),
        IOSUiSettings(minimumAspectRatio: 1.0),
      ],
    );

    if (croppedfile != null) {
      return croppedfile;
    }

    return null;
  }

  Future<String> _recognizeTextFromImage({required String imgPath}) async {
    final textRecognizer = TextRecognizer(script: TextRecognitionScript.latin);

    final image = InputImage.fromFile(File(imgPath));
    final recognized = await textRecognizer.processImage(image);

    return recognized.text;
  }

  Future<void> _processImageExtractText({
    required ImageSource imageSource,
  }) async {
    final imageFile = await _pickerImage(source: imageSource);

    if (imageFile == null) return;

    final croppedImage = await _cropImage(imageFile: imageFile);

    if (croppedImage == null) return;

    final recognizedText = await _recognizeTextFromImage(
      imgPath: croppedImage.path,
    );


    setState(() {
      _extractedText = recognizedText;
      imagePath = croppedImage.path;
    });
    

    if (isClickCard) {
      cardDetails = Helper.parseCard(_extractedText);
      print(cardDetails.toString());
    } else {
      passbookDetails = Helper.parsePassbook(_extractedText);
      print(passbookDetails.toString());
    }
  }
}
