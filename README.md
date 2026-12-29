# UI Masked Text

[![pub package](https://img.shields.io/pub/v/ui_masked_text.svg)](https://pub.dev/packages/ui_masked_text)
[![license: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](https://github.com/AlnasHossain/ui_masked_text/blob/main/LICENSE)

A Flutter text widget that masks private values such as emails, phone numbers and card numbers, so they can't be read over someone's shoulder.

It only changes what is shown on screen. The original value stays in memory, so don't treat it as encryption.

| Light | Dark |
| --- | --- |
| <img src="https://raw.githubusercontent.com/AlnasHossain/ui_masked_text/main/screenshots/profile_light.png" width="260" alt="Client profile, light theme"> | <img src="https://raw.githubusercontent.com/AlnasHossain/ui_masked_text/main/screenshots/profile_dark.png" width="260" alt="Client profile, dark theme"> |

## Features
* Seven built-in formats: `name`, `email`, `phone`, `creditCard`, `bankAccount`, `ssn` and `token`.
* `MaskType.custom` for your own rule.
* Change the mask character, the number of visible characters and the text style.
* No dependencies.

## Getting started
Add `ui_masked_text` to your `pubspec.yaml` dependencies:

```yaml
dependencies:
  ui_masked_text: ^0.0.4
```

## Basic Usage

Use `MaskedText` where you would use `Text`.

```dart
import 'package:ui_masked_text/ui_masked_text.dart';

// 1. User Name (Preserves first name and first letter of last name)
MaskedText('Joe Smith', maskType: MaskType.name) 
// Renders: Joe S••••

// 2. Email (Keeps the first 2 letters and the domain intact)
MaskedText('donjohn@gmail.com', maskType: MaskType.email) 
// Renders: do•••••@gmail.com

// 3. Phone Number (Shows only the last 4 digits)
MaskedText('+91 98765 43210', maskType: MaskType.phone) 
// Renders: ••••••••3210

// 4. Credit Card (Formats into blocks of 4)
MaskedText('4111222233334444', maskType: MaskType.creditCard) 
// Renders: •••• •••• •••• 4444

// 5. Bank Account (Hides all but the last 4 digits)
MaskedText('123456789012', maskType: MaskType.bankAccount) 
// Renders: ••••••••9012

// 6. National ID / SSN (Formats to 3-2-4)
MaskedText('123456789', maskType: MaskType.ssn) 
// Renders: •••-••-6789

// 7. API / Crypto Token (Shows first 4 and last 4)
MaskedText('sk_live_998877665544', maskType: MaskType.token) 
// Renders: sk_l••••••••••••5544
```

## Customization

```dart
// Another mask character, two visible digits
MaskedText(
  '9876543210',
  maskType: MaskType.phone,
  maskChar: 'X',
  visibleEndChars: 2,
  style: TextStyle(fontSize: 16, color: Colors.grey),
) // Renders: XXXXXXXX10

// Your own rule
MaskedText(
  'ABC-FIN-998822',
  maskType: MaskType.custom,
  customMasker: (String input) {
    if (input.length > 8) {
      return '${input.substring(0, 4)}XXXXXX${input.substring(input.length - 2)}';
    }
    return input;
  },
) // Renders: ABC-XXXXXX22
```

## Example

The [`example`](https://github.com/AlnasHossain/ui_masked_text/tree/main/example) folder has a complete client profile with a switch to show or hide the values.

## Issues

Found a bug or missing a feature? Open an issue on [GitHub](https://github.com/AlnasHossain/ui_masked_text/issues).
