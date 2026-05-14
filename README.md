# Card & Passbook OCR Flutter Project

A Flutter application that extracts Card Details and Passbook Details using OCR (Optical Character Recognition) with Google ML Kit.

The application can:

- Extract Card Number
- Extract Expiry Date
- Extract Card Holder Name
- Extract Account Number
- Extract Account Holder Name
- Extract IFSC Code
- Validate Card Number using Luhn Algorithm

---

# Features

## Card OCR
- Scan card image using camera
- Extract card details from image
- Validate card number using Luhn Algorithm

## Passbook OCR
- Extract account number
- Extract account holder name
- Extract IFSC code

## Image Processing
- Pick image from device
- Crop image before processing
- Improve OCR readability using image cropping

---

# Libraries Used

```yaml
dependencies:
  image_picker: ^1.1.2
  image_cropper: ^7.0.5
  google_mlkit_text_recognition: ^0.13.0
````

### Purpose of Libraries

| Library                       | Purpose                           |
| ----------------------------- | --------------------------------- |
| image_picker                  | Select image from gallery/camera  |
| image_cropper                 | Crop image before OCR             |
| google_mlkit_text_recognition | Extract text from image using OCR |

---

# Steps to Run the Flutter Project

## 1. Clone the Project

```bash
git clone https://github.com/Kamleshkkb/ocr_scanner.git
```

---

## 2. Open Project

```bash
cd project_name
```

---

## 3. Install Dependencies

```bash
flutter pub get
```

---

## 4. Run the Project

```bash
flutter run
```

# Assumptions Made

* OCR works best with clear and high-quality images
* Card number format follows standard 16-digit pattern
* IFSC code follows standard Indian banking format
* Passbook text is readable and not heavily blurred
* Card holder and account holder names are mostly uppercase in OCR output
* User crops image properly before processing

---

# What Was Skipped and Why

## 1. Multi-language OCR

Only English text recognition was implemented to reduce complexity and improve accuracy.

## 2. Advanced OCR Error Correction

OCR may return incorrect characters in low-quality images. Advanced AI-based correction was skipped due to time and scope limitations.

## 3. Card Type Detection

(Visa, MasterCard, RuPay, etc.) was not implemented because it was outside the core requirement.

---

# Card Validation

The app validates card numbers using the Luhn Algorithm.

Validation checks:

* Valid digit format
* Valid checksum
* Removes spaces and hyphens before validation

---

# Future Improvements

* Real-time camera scanning
* Multi-language support
* Better OCR error correction
* Card type detection
* Secure local storage
* Export extracted details

---

# Tech Stack

* Flutter
* Dart
* Google ML Kit OCR

```
```
