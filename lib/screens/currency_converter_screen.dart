import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:intl/intl.dart';
import '../models/country.dart';
import '../models/exchange_rate.dart';
import '../services/countries_service.dart';
import '../services/currency_service.dart';
import '../services/number_format_service.dart';
import '../services/flag_service.dart';

class CurrencyConverterScreen extends StatefulWidget {
  const CurrencyConverterScreen({super.key});

  @override
  State<CurrencyConverterScreen> createState() => _CurrencyConverterScreenState();
}

class _CurrencyConverterScreenState extends State<CurrencyConverterScreen> {
  final TextEditingController _amountController = TextEditingController();
  final NumberFormat _numberFormat = NumberFormat('#,##0.00');
  
  Country _fromCountry = CountriesService.getDefaultCountry();
  Country? _toCountry;
  ExchangeRate? _currentRate;
  double _convertedAmount = 0.0;
  bool _isLoading = false;
  String? _errorMessage;
  DateTime? _lastUpdated;
  NumberFormatType _selectedFormatType = NumberFormatType.indian;
  bool _useRealFlags = true;

  @override
  void initState() {
    super.initState();
    _amountController.text = '1';
    _toCountry = CountriesService.getAllCountries().firstWhere(
      (country) => country.currencyCode == 'USD',
      orElse: () => CountriesService.getAllCountries()[1],
    );
    _convertCurrency();
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _convertCurrency() async {
    if (_toCountry == null) return;

    final amountText = _amountController.text.replaceAll(',', '');
    if (amountText.isEmpty) {
      setState(() {
        _convertedAmount = 0.0;
        _currentRate = null;
        _errorMessage = null;
      });
      return;
    }

    final amount = double.tryParse(amountText);
    if (amount == null || amount < 0) {
      setState(() {
        _errorMessage = 'Please enter a valid amount';
        _convertedAmount = 0.0;
      });
      return;
    }

    // Check maximum limit (10 crore = 100,000,000)
    if (amount > 100000000) {
      setState(() {
        _errorMessage = 'Amount cannot exceed ₹10 crore (10,00,00,000)';
        _convertedAmount = 0.0;
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final rate = await CurrencyService.getExchangeRate(
        _fromCountry.currencyCode,
        _toCountry!.currencyCode,
      );

      if (rate != null) {
        setState(() {
          _currentRate = rate;
          _convertedAmount = rate.convert(amount);
          _lastUpdated = rate.lastUpdated;
          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMessage = 'Unable to fetch exchange rate. Please try again.';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Network error. Please check your connection.';
        _isLoading = false;
      });
    }
  }

  void _swapCurrencies() {
    if (_toCountry != null) {
      setState(() {
        final temp = _fromCountry;
        _fromCountry = _toCountry!;
        _toCountry = temp;
      });
      _convertCurrency();
    }
  }

  String _formatAmount(double amount) {
    return NumberFormatService.formatAmount(amount, _selectedFormatType);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text(
          'ExchangeEase',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        backgroundColor: const Color(0xFF1E88E5),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Amount Input Card
            Card(
              elevation: 8,
              shadowColor: Colors.black26,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Amount',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _amountController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                        TextInputFormatter.withFunction((oldValue, newValue) {
                          if (newValue.text.isEmpty) return newValue;
                          final double? value = double.tryParse(newValue.text.replaceAll(',', ''));
                          if (value == null) return oldValue;
                          final formatted = NumberFormat('#,##0.##').format(value);
                          return TextEditingValue(
                            text: formatted,
                            selection: TextSelection.collapsed(offset: formatted.length),
                          );
                        }),
                      ],
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                      decoration: InputDecoration(
                        hintText: '0.00',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.grey[300]!),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Color(0xFF1E88E5), width: 2),
                        ),
                        prefixIcon: Padding(
                          padding: const EdgeInsets.all(16),
                          child: FlagService.getFlagWidget(
                            _fromCountry.code,
                            size: 20,
                            useRealFlag: _useRealFlags,
                          ),
                        ),
                        suffixText: _fromCountry.currencyCode,
                        suffixStyle: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[600],
                        ),
                      ),
                      onChanged: (value) => _convertCurrency(),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Currency Selection Row
            Row(
              children: [
                // From Currency Dropdown
                Expanded(
                  child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'From',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 8),
                          DropdownSearch<Country>(
                            selectedItem: _fromCountry,
                            items: CountriesService.getAllCountries(),
                            itemAsString: (country) => '${FlagService.getEmojiFlag(country.code)} ${country.name}',
                            onChanged: (country) {
                              if (country != null) {
                                setState(() {
                                  _fromCountry = country;
                                });
                                _convertCurrency();
                              }
                            },
                            dropdownDecoratorProps: const DropDownDecoratorProps(
                              dropdownSearchDecoration: InputDecoration(
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.zero,
                              ),
                            ),
                            popupProps: PopupProps.menu(
                              showSearchBox: true,
                              searchFieldProps: const TextFieldProps(
                                decoration: InputDecoration(
                                  hintText: 'Search countries...',
                                  prefixIcon: Icon(Icons.search),
                                ),
                              ),
                              itemBuilder: (context, country, isSelected) {
                                return ListTile(
                                  leading: FlagService.getFlagWidget(
                                    country.code,
                                    size: 20,
                                    useRealFlag: _useRealFlags,
                                  ),
                                  title: Text(country.name),
                                  subtitle: Text('${country.currencyCode} - ${country.currencyName}'),
                                  selected: isSelected,
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                
                // Swap Button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E88E5),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: IconButton(
                      onPressed: _swapCurrencies,
                      icon: const Icon(
                        Icons.swap_horiz,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                  ),
                ),
                
                // To Currency Dropdown
                Expanded(
                  child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'To',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 8),
                          DropdownSearch<Country>(
                            selectedItem: _toCountry,
                            items: CountriesService.getAllCountries(),
                            itemAsString: (country) => '${FlagService.getEmojiFlag(country.code)} ${country.name}',
                            onChanged: (country) {
                              if (country != null) {
                                setState(() {
                                  _toCountry = country;
                                });
                                _convertCurrency();
                              }
                            },
                            dropdownDecoratorProps: const DropDownDecoratorProps(
                              dropdownSearchDecoration: InputDecoration(
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.zero,
                              ),
                            ),
                            popupProps: PopupProps.menu(
                              showSearchBox: true,
                              searchFieldProps: const TextFieldProps(
                                decoration: InputDecoration(
                                  hintText: 'Search countries...',
                                  prefixIcon: Icon(Icons.search),
                                ),
                              ),
                              itemBuilder: (context, country, isSelected) {
                                return ListTile(
                                  leading: FlagService.getFlagWidget(
                                    country.code,
                                    size: 20,
                                    useRealFlag: _useRealFlags,
                                  ),
                                  title: Text(country.name),
                                  subtitle: Text('${country.currencyCode} - ${country.currencyName}'),
                                  selected: isSelected,
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // Result Card
            Card(
              elevation: 8,
              shadowColor: Colors.black26,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1E88E5), Color(0xFF1976D2)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        if (_toCountry != null)
                          FlagService.getFlagWidget(
                            _toCountry!.code,
                            size: 24,
                            useRealFlag: _useRealFlags,
                          ),
                        const SizedBox(width: 8),
                        Text(
                          'Converted Amount',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (_isLoading)
                      const Row(
                        children: [
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          ),
                          SizedBox(width: 12),
                          Text(
                            'Converting...',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      )
                    else if (_errorMessage != null)
                      Text(
                        _errorMessage!,
                        style: const TextStyle(
                          color: Colors.redAccent,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      )
                    else
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${_formatAmount(_convertedAmount)} ${_toCountry?.currencyCode ?? ''}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (_currentRate != null) ...[
                            const SizedBox(height: 8),
                            Text(
                              '1 ${_fromCountry.currencyCode} = ${_numberFormat.format(_currentRate!.rate)} ${_toCountry?.currencyCode ?? ''}',
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                            if (_lastUpdated != null)
                              Text(
                                'Updated: ${DateFormat('MMM dd, yyyy HH:mm').format(_lastUpdated!)}',
                                style: const TextStyle(
                                  color: Colors.white60,
                                  fontSize: 12,
                                ),
                              ),
                          ],
                        ],
                      ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Quick Amount Buttons
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Quick Amounts',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _buildQuickAmountButton('100'),
                        _buildQuickAmountButton('1,000'),
                        _buildQuickAmountButton('10,000'),
                        _buildQuickAmountButton('1,00,000'),
                        _buildQuickAmountButton('10,00,000'),
                        _buildQuickAmountButton('1,00,00,000'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Format Options Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Display Options',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 12),
                    
                    // Number Format Options
                    Text(
                      'Number Format',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: NumberFormatService.getFormatTypeNames()
                          .asMap()
                          .entries
                          .map((entry) {
                        final index = entry.key;
                        final name = entry.value;
                        final isSelected = NumberFormatService.getFormatTypeByIndex(index) == _selectedFormatType;
                        
                        return FilterChip(
                          label: Text(
                            name,
                            style: TextStyle(
                              fontSize: 12,
                              color: isSelected ? Colors.white : Colors.grey[700],
                            ),
                          ),
                          selected: isSelected,
                          onSelected: (selected) {
                            if (selected) {
                              setState(() {
                                _selectedFormatType = NumberFormatService.getFormatTypeByIndex(index);
                              });
                            }
                          },
                          backgroundColor: Colors.grey[100],
                          selectedColor: const Color(0xFF1E88E5),
                          checkmarkColor: Colors.white,
                        );
                      }).toList(),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Flag Options
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Use Real Country Flags',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey[600],
                          ),
                        ),
                        Switch(
                          value: _useRealFlags,
                          onChanged: (value) {
                            setState(() {
                              _useRealFlags = value;
                            });
                          },
                          activeColor: const Color(0xFF1E88E5),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAmountButton(String amount) {
    return ElevatedButton(
      onPressed: () {
        _amountController.text = amount;
        _convertCurrency();
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey[100],
        foregroundColor: Colors.grey[700],
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: Colors.grey[300]!),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
      child: Text(
        amount,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
