import 'package:flutter/material.dart';

class FlagService {
  // Map of country codes to flag URLs from flagcdn.com (free CDN)
  static const Map<String, String> _flagUrls = {
    'IN': 'https://flagcdn.com/w40/in.png',
    'US': 'https://flagcdn.com/w40/us.png',
    'GB': 'https://flagcdn.com/w40/gb.png',
    'EU': 'https://flagcdn.com/w40/eu.png',
    'JP': 'https://flagcdn.com/w40/jp.png',
    'CA': 'https://flagcdn.com/w40/ca.png',
    'AU': 'https://flagcdn.com/w40/au.png',
    'CH': 'https://flagcdn.com/w40/ch.png',
    'CN': 'https://flagcdn.com/w40/cn.png',
    'KR': 'https://flagcdn.com/w40/kr.png',
    'SG': 'https://flagcdn.com/w40/sg.png',
    'HK': 'https://flagcdn.com/w40/hk.png',
    'NZ': 'https://flagcdn.com/w40/nz.png',
    'SE': 'https://flagcdn.com/w40/se.png',
    'NO': 'https://flagcdn.com/w40/no.png',
    'DK': 'https://flagcdn.com/w40/dk.png',
    'RU': 'https://flagcdn.com/w40/ru.png',
    'BR': 'https://flagcdn.com/w40/br.png',
    'MX': 'https://flagcdn.com/w40/mx.png',
    'ZA': 'https://flagcdn.com/w40/za.png',
    'TR': 'https://flagcdn.com/w40/tr.png',
    'TH': 'https://flagcdn.com/w40/th.png',
    'MY': 'https://flagcdn.com/w40/my.png',
    'ID': 'https://flagcdn.com/w40/id.png',
    'PH': 'https://flagcdn.com/w40/ph.png',
    'VN': 'https://flagcdn.com/w40/vn.png',
    'BD': 'https://flagcdn.com/w40/bd.png',
    'PK': 'https://flagcdn.com/w40/pk.png',
    'LK': 'https://flagcdn.com/w40/lk.png',
    'NP': 'https://flagcdn.com/w40/np.png',
    'AE': 'https://flagcdn.com/w40/ae.png',
    'SA': 'https://flagcdn.com/w40/sa.png',
    'KW': 'https://flagcdn.com/w40/kw.png',
    'QA': 'https://flagcdn.com/w40/qa.png',
    'IL': 'https://flagcdn.com/w40/il.png',
    'EG': 'https://flagcdn.com/w40/eg.png',
  };

  // Fallback emoji flags
  static const Map<String, String> _emojiFlags = {
    'IN': '🇮🇳',
    'US': '🇺🇸',
    'GB': '🇬🇧',
    'EU': '🇪🇺',
    'JP': '🇯🇵',
    'CA': '🇨🇦',
    'AU': '🇦🇺',
    'CH': '🇨🇭',
    'CN': '🇨🇳',
    'KR': '🇰🇷',
    'SG': '🇸🇬',
    'HK': '🇭🇰',
    'NZ': '🇳🇿',
    'SE': '🇸🇪',
    'NO': '🇳🇴',
    'DK': '🇩🇰',
    'RU': '🇷🇺',
    'BR': '🇧🇷',
    'MX': '🇲🇽',
    'ZA': '🇿🇦',
    'TR': '🇹🇷',
    'TH': '🇹🇭',
    'MY': '🇲🇾',
    'ID': '🇮🇩',
    'PH': '🇵🇭',
    'VN': '🇻🇳',
    'BD': '🇧🇩',
    'PK': '🇵🇰',
    'LK': '🇱🇰',
    'NP': '🇳🇵',
    'AE': '🇦🇪',
    'SA': '🇸🇦',
    'KW': '🇰🇼',
    'QA': '🇶🇦',
    'IL': '🇮🇱',
    'EG': '🇪🇬',
  };

  static Widget getFlagWidget(String countryCode, {double size = 24, bool useRealFlag = true}) {
    if (useRealFlag && _flagUrls.containsKey(countryCode)) {
      return Container(
        width: size,
        height: size * 0.75, // Standard flag ratio
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(2),
          child: Image.network(
            _flagUrls[countryCode]!,
            width: size,
            height: size * 0.75,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              // Fallback to emoji if network image fails
              return Container(
                width: size,
                height: size * 0.75,
                alignment: Alignment.center,
                child: Text(
                  _emojiFlags[countryCode] ?? '🏳️',
                  style: TextStyle(fontSize: size * 0.8),
                ),
              );
            },
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                width: size,
                height: size * 0.75,
                alignment: Alignment.center,
                child: SizedBox(
                  width: size * 0.5,
                  height: size * 0.5,
                  child: CircularProgressIndicator(
                    strokeWidth: 1,
                    value: loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                        : null,
                  ),
                ),
              );
            },
          ),
        ),
      );
    } else {
      // Use emoji flag as fallback
      return Text(
        _emojiFlags[countryCode] ?? '🏳️',
        style: TextStyle(fontSize: size * 0.8),
      );
    }
  }

  static String getFlagUrl(String countryCode) {
    return _flagUrls[countryCode] ?? '';
  }

  static String getEmojiFlag(String countryCode) {
    return _emojiFlags[countryCode] ?? '🏳️';
  }
}
