import '../models/country.dart';

class CountriesService {
  static const List<Country> _countries = [
    Country(
      name: 'India',
      code: 'IN',
      currencyCode: 'INR',
      currencyName: 'Indian Rupee',
      flag: '🇮🇳',
    ),
    Country(
      name: 'United States',
      code: 'US',
      currencyCode: 'USD',
      currencyName: 'US Dollar',
      flag: '🇺🇸',
    ),
    Country(
      name: 'United Kingdom',
      code: 'GB',
      currencyCode: 'GBP',
      currencyName: 'British Pound',
      flag: '🇬🇧',
    ),
    Country(
      name: 'European Union',
      code: 'EU',
      currencyCode: 'EUR',
      currencyName: 'Euro',
      flag: '🇪🇺',
    ),
    Country(
      name: 'Japan',
      code: 'JP',
      currencyCode: 'JPY',
      currencyName: 'Japanese Yen',
      flag: '🇯🇵',
    ),
    Country(
      name: 'Canada',
      code: 'CA',
      currencyCode: 'CAD',
      currencyName: 'Canadian Dollar',
      flag: '🇨🇦',
    ),
    Country(
      name: 'Australia',
      code: 'AU',
      currencyCode: 'AUD',
      currencyName: 'Australian Dollar',
      flag: '🇦🇺',
    ),
    Country(
      name: 'Switzerland',
      code: 'CH',
      currencyCode: 'CHF',
      currencyName: 'Swiss Franc',
      flag: '🇨🇭',
    ),
    Country(
      name: 'China',
      code: 'CN',
      currencyCode: 'CNY',
      currencyName: 'Chinese Yuan',
      flag: '🇨🇳',
    ),
    Country(
      name: 'South Korea',
      code: 'KR',
      currencyCode: 'KRW',
      currencyName: 'South Korean Won',
      flag: '🇰🇷',
    ),
    Country(
      name: 'Singapore',
      code: 'SG',
      currencyCode: 'SGD',
      currencyName: 'Singapore Dollar',
      flag: '🇸🇬',
    ),
    Country(
      name: 'Hong Kong',
      code: 'HK',
      currencyCode: 'HKD',
      currencyName: 'Hong Kong Dollar',
      flag: '🇭🇰',
    ),
    Country(
      name: 'New Zealand',
      code: 'NZ',
      currencyCode: 'NZD',
      currencyName: 'New Zealand Dollar',
      flag: '🇳🇿',
    ),
    Country(
      name: 'Sweden',
      code: 'SE',
      currencyCode: 'SEK',
      currencyName: 'Swedish Krona',
      flag: '🇸🇪',
    ),
    Country(
      name: 'Norway',
      code: 'NO',
      currencyCode: 'NOK',
      currencyName: 'Norwegian Krone',
      flag: '🇳🇴',
    ),
    Country(
      name: 'Denmark',
      code: 'DK',
      currencyCode: 'DKK',
      currencyName: 'Danish Krone',
      flag: '🇩🇰',
    ),
    Country(
      name: 'Russia',
      code: 'RU',
      currencyCode: 'RUB',
      currencyName: 'Russian Ruble',
      flag: '🇷🇺',
    ),
    Country(
      name: 'Brazil',
      code: 'BR',
      currencyCode: 'BRL',
      currencyName: 'Brazilian Real',
      flag: '🇧🇷',
    ),
    Country(
      name: 'Mexico',
      code: 'MX',
      currencyCode: 'MXN',
      currencyName: 'Mexican Peso',
      flag: '🇲🇽',
    ),
    Country(
      name: 'South Africa',
      code: 'ZA',
      currencyCode: 'ZAR',
      currencyName: 'South African Rand',
      flag: '🇿🇦',
    ),
    Country(
      name: 'Turkey',
      code: 'TR',
      currencyCode: 'TRY',
      currencyName: 'Turkish Lira',
      flag: '🇹🇷',
    ),
    Country(
      name: 'Thailand',
      code: 'TH',
      currencyCode: 'THB',
      currencyName: 'Thai Baht',
      flag: '🇹🇭',
    ),
    Country(
      name: 'Malaysia',
      code: 'MY',
      currencyCode: 'MYR',
      currencyName: 'Malaysian Ringgit',
      flag: '🇲🇾',
    ),
    Country(
      name: 'Indonesia',
      code: 'ID',
      currencyCode: 'IDR',
      currencyName: 'Indonesian Rupiah',
      flag: '🇮🇩',
    ),
    Country(
      name: 'Philippines',
      code: 'PH',
      currencyCode: 'PHP',
      currencyName: 'Philippine Peso',
      flag: '🇵🇭',
    ),
    Country(
      name: 'Vietnam',
      code: 'VN',
      currencyCode: 'VND',
      currencyName: 'Vietnamese Dong',
      flag: '🇻🇳',
    ),
    Country(
      name: 'Bangladesh',
      code: 'BD',
      currencyCode: 'BDT',
      currencyName: 'Bangladeshi Taka',
      flag: '🇧🇩',
    ),
    Country(
      name: 'Pakistan',
      code: 'PK',
      currencyCode: 'PKR',
      currencyName: 'Pakistani Rupee',
      flag: '🇵🇰',
    ),
    Country(
      name: 'Sri Lanka',
      code: 'LK',
      currencyCode: 'LKR',
      currencyName: 'Sri Lankan Rupee',
      flag: '🇱🇰',
    ),
    Country(
      name: 'Nepal',
      code: 'NP',
      currencyCode: 'NPR',
      currencyName: 'Nepalese Rupee',
      flag: '🇳🇵',
    ),
    Country(
      name: 'United Arab Emirates',
      code: 'AE',
      currencyCode: 'AED',
      currencyName: 'UAE Dirham',
      flag: '🇦🇪',
    ),
    Country(
      name: 'Saudi Arabia',
      code: 'SA',
      currencyCode: 'SAR',
      currencyName: 'Saudi Riyal',
      flag: '🇸🇦',
    ),
    Country(
      name: 'Kuwait',
      code: 'KW',
      currencyCode: 'KWD',
      currencyName: 'Kuwaiti Dinar',
      flag: '🇰🇼',
    ),
    Country(
      name: 'Qatar',
      code: 'QA',
      currencyCode: 'QAR',
      currencyName: 'Qatari Riyal',
      flag: '🇶🇦',
    ),
    Country(
      name: 'Israel',
      code: 'IL',
      currencyCode: 'ILS',
      currencyName: 'Israeli Shekel',
      flag: '🇮🇱',
    ),
    Country(
      name: 'Egypt',
      code: 'EG',
      currencyCode: 'EGP',
      currencyName: 'Egyptian Pound',
      flag: '🇪🇬',
    ),
  ];

  static List<Country> getAllCountries() {
    return List.from(_countries);
  }

  static Country getDefaultCountry() {
    return _countries.first; // India
  }

  static Country? getCountryByCode(String code) {
    try {
      return _countries.firstWhere((country) => country.code == code);
    } catch (e) {
      return null;
    }
  }

  static Country? getCountryByCurrencyCode(String currencyCode) {
    try {
      return _countries.firstWhere((country) => country.currencyCode == currencyCode);
    } catch (e) {
      return null;
    }
  }

  static List<Country> searchCountries(String query) {
    if (query.isEmpty) return getAllCountries();
    
    final lowercaseQuery = query.toLowerCase();
    return _countries.where((country) =>
      country.name.toLowerCase().contains(lowercaseQuery) ||
      country.currencyName.toLowerCase().contains(lowercaseQuery) ||
      country.currencyCode.toLowerCase().contains(lowercaseQuery)
    ).toList();
  }
}
