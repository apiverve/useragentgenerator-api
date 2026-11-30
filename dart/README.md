# User Agent Generator API - Dart/Flutter Client

User Agent Generator creates realistic user agent strings for desktop, mobile, and tablet devices. Each request outputs the complete string with parsed browser and operating system names and versions, while paid plans add engine and CPU details.

[![pub package](https://img.shields.io/pub/v/apiverve_useragentgenerator.svg)](https://pub.dev/packages/apiverve_useragentgenerator)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [User Agent Generator API](https://apiverve.com/marketplace/useragentgenerator?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_useragentgenerator: ^1.2.7
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_useragentgenerator/apiverve_useragentgenerator.dart';

void main() async {
  final client = UseragentgeneratorClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'device': 'desktop',
      'browser': 'chrome',
      'os': 'windows'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "ua": "Mozilla/5.0 (Windows NT 6.4) AppleWebKit/537.36.0 (KHTML, like Gecko) Chrome/94.0.0.0 Safari/537.36.0",
    "browser": {
      "name": "Chrome",
      "version": "94.0.0.0",
      "major": "94"
    },
    "engine": {
      "name": "Blink",
      "version": "94.0.0.0"
    },
    "os": {
      "name": "Windows",
      "version": "10"
    },
    "device": {},
    "cpu": {}
  }
}
```

## API Reference

- **API Home:** [User Agent Generator API](https://apiverve.com/marketplace/useragentgenerator?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/useragentgenerator](https://docs.apiverve.com/ref/useragentgenerator?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
