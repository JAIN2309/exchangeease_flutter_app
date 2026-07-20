# ExchangeEase - Currency Converter

[![Live Demo](https://img.shields.io/badge/demo-live-blue.svg)](https://jain2309.github.io/exchangeease_flutter_app/)

A modern Flutter currency converter app with real-time exchange rates, featuring a beautiful UI and comprehensive currency support.

## Features

✨ **Modern UI Design**
- Clean, intuitive interface with Material Design 3
- Gradient backgrounds and smooth animations
- Responsive layout that works on all screen sizes

💱 **Currency Conversion**
- Real-time exchange rates from reliable API (ExchangeRate-API)
- Support for 35+ major world currencies
- Smart caching to reduce API calls and improve performance
- Maximum input limit of ₹10 crore (10,00,00,000)

🔍 **Smart Search**
- Searchable dropdown for easy currency selection
- Search by country name, currency name, or currency code
- India (INR) set as default "From" currency

🚀 **Enhanced Features**
- Animated splash screen with custom logo
- Quick amount buttons for common values
- Currency swap functionality
- **Multiple number format options**: Standard, Indian (Cr/L/K), International (M/B/K), Compact
- **Real country flags**: Toggle between emoji flags and actual country flag images
- Offline support with cached exchange rates
- Error handling with user-friendly messages
- Customizable display preferences

## Supported Currencies

The app supports major world currencies including:
- Indian Rupee (INR) 🇮🇳
- US Dollar (USD) 🇺🇸
- Euro (EUR) 🇪🇺
- British Pound (GBP) 🇬🇧
- Japanese Yen (JPY) 🇯🇵
- And 30+ more currencies...

## Getting Started

### Prerequisites
- Flutter SDK (3.6.1 or higher)
- Dart SDK
- Android Studio / VS Code
- Internet connection for real-time exchange rates

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd currency_converter
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate splash screen (optional)**
   ```bash
   flutter pub run flutter_native_splash:create
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   ├── country.dart         # Country data model
│   └── exchange_rate.dart   # Exchange rate model
├── services/
│   ├── countries_service.dart # Country data service
│   └── currency_service.dart  # Currency API service
├── screens/
│   ├── splash_screen.dart     # Animated splash screen
│   └── currency_converter_screen.dart # Main converter UI
└── widgets/
    └── splash_logo.dart      # Custom splash logo widget
```

## API Integration

The app uses [ExchangeRate-API](https://exchangerate-api.com/) for real-time currency exchange rates:
- Free tier with 1,500 requests/month
- Reliable and fast response times
- Automatic caching for 30 minutes
- Fallback to cached data during network issues

## Display Options

### Number Format Types
The app offers multiple ways to display converted amounts:

1. **Standard Format**: `1,234,567.89`
2. **Indian Format**: `12.35 L` (Lakh), `1.23 Cr` (Crore), `12.35 K` (Thousand)
3. **International Format**: `1.23 M` (Million), `1.23 B` (Billion), `12.35 K` (Thousand)
4. **Compact Format**: `1.2K`, `1.2M`, etc.

### Flag Display Options
- **Real Country Flags**: High-quality flag images from flagcdn.com
- **Emoji Flags**: Unicode flag emojis as fallback
- Toggle between both options in Display Settings

## Key Dependencies

- `http: ^1.1.0` - HTTP client for API calls
- `dropdown_search: ^5.0.6` - Searchable dropdown widget
- `intl: ^0.19.0` - Number formatting and internationalization
- `flutter_native_splash: ^2.3.10` - Native splash screen generation
- `shared_preferences: ^2.2.2` - Local data persistence

## Building for Release

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgments

- Exchange rates provided by [ExchangeRate-API](https://exchangerate-api.com/)
- Flag emojis for visual country representation
- Flutter community for excellent packages and documentation
