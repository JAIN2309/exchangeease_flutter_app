import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/exchange_rate.dart';

class CurrencyService {
  static const String _baseUrl = 'https://api.exchangerate-api.com/v4/latest';
  
  // Cache for exchange rates
  static final Map<String, ExchangeRate> _cache = {};
  static DateTime? _lastCacheUpdate;
  static const Duration _cacheValidDuration = Duration(minutes: 30);

  static Future<ExchangeRate?> getExchangeRate(String fromCurrency, String toCurrency) async {
    try {
      // Check cache first
      final cacheKey = '${fromCurrency}_$toCurrency';
      if (_cache.containsKey(cacheKey) && _isCacheValid()) {
        return _cache[cacheKey];
      }

      // If same currency, return rate of 1
      if (fromCurrency == toCurrency) {
        final rate = ExchangeRate(
          baseCurrency: fromCurrency,
          targetCurrency: toCurrency,
          rate: 1.0,
          lastUpdated: DateTime.now(),
        );
        _cache[cacheKey] = rate;
        return rate;
      }

      // Fetch from API
      final response = await http.get(
        Uri.parse('$_baseUrl/$fromCurrency'),
        headers: {'Accept': 'application/json'},
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        
        if (data['rates'] != null && data['rates'][toCurrency] != null) {
          final rate = ExchangeRate.fromJson(data, fromCurrency, toCurrency);
          
          // Update cache
          _cache[cacheKey] = rate;
          _lastCacheUpdate = DateTime.now();
          
          return rate;
        } else {
          throw Exception('Currency $toCurrency not found in exchange rates');
        }
      } else {
        throw Exception('Failed to fetch exchange rate: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching exchange rate: $e');
      
      // Try to return cached data even if expired in case of network error
      final cacheKey = '${fromCurrency}_$toCurrency';
      if (_cache.containsKey(cacheKey)) {
        return _cache[cacheKey];
      }
      
      return null;
    }
  }

  static bool _isCacheValid() {
    if (_lastCacheUpdate == null) return false;
    return DateTime.now().difference(_lastCacheUpdate!) < _cacheValidDuration;
  }

  static void clearCache() {
    _cache.clear();
    _lastCacheUpdate = null;
  }

  static Future<Map<String, double>?> getMultipleRates(String baseCurrency, List<String> targetCurrencies) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/$baseCurrency'),
        headers: {'Accept': 'application/json'},
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final rates = <String, double>{};
        
        for (final currency in targetCurrencies) {
          if (data['rates'][currency] != null) {
            rates[currency] = (data['rates'][currency] as num).toDouble();
          }
        }
        
        return rates;
      }
    } catch (e) {
      print('Error fetching multiple exchange rates: $e');
    }
    
    return null;
  }
}
