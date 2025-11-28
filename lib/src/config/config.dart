import 'package:flutter/foundation.dart';
import 'config_dev.dart' as dev;
import 'config_prod.dart' as prod;

class Config {
  static bool releaseMode = const bool.fromEnvironment("kReleaseMode");

  //static bool releaseMode = kReleaseMode;

  static String get baseUrl {
    if (releaseMode) {
      return prod.baseUrl;
    } else {
      return dev.baseUrl;
    }
  }

  static String get paymentKey {
    if (releaseMode) {
      return prod.paymentKey;
    } else {
      return dev.paymentKey;
    }
  }

  static String get logoRedirectUrl {
    if (releaseMode) {
      return prod.logoRedirectUrl;
    } else {
      return dev.logoRedirectUrl;
    }
  }

  static String get dashboardEventWebsiteRedirect {
    if (releaseMode) {
      return prod.dashboardEventWebsiteRedirect;
    } else {
      return dev.dashboardEventWebsiteRedirect;
    }
  }

  static String get privacyUrl {
    if (releaseMode) {
      return prod.privacyUrl;
    } else {
      return dev.privacyUrl;
    }
  }

  static String get startupPitchPrivacyUrl {
    if (releaseMode) {
      return prod.startupPitchPrivacyUrl;
    } else {
      return dev.startupPitchPrivacyUrl;
    }
  }

  static String get termsUrl {
    if (releaseMode) {
      return prod.termsUrl;
    } else {
      return dev.termsUrl;
    }
  }

  static String get pdfUrl {
    if (releaseMode) {
      return prod.pdfUrl;
    } else {
      return dev.pdfUrl;
    }
  }

  static String get websiteUrl {
    if (releaseMode) {
      return prod.websiteUrl;
    } else {
      return dev.websiteUrl;
    }
  }

  static String get profileFileUrl {
    if (releaseMode) {
      return prod.profileFileUrl;
    } else {
      return dev.profileFileUrl;
    }
  }

  static String get presentationFileUrl {
    if (releaseMode) {
      return prod.presentationFileUrl;
    } else {
      return dev.presentationFileUrl;
    }
  }

  // Multi-organization support
  
  static String get baseDomain {
    if (releaseMode) {
      return 'eventum.com';
    } else {
      return 'eventum-dev.com';
    }
  }

  // Multi-currency support
  
  static List<String> get supportedCurrencies => [
    'INR', // Indian Rupee
    'USD', // US Dollar
    'EUR', // Euro
    'GBP', // British Pound
    'AUD', // Australian Dollar
    'CAD', // Canadian Dollar
    'SGD', // Singapore Dollar
    'AED', // UAE Dirham
    'MYR', // Malaysian Ringgit
  ];

  static String get defaultCurrency => 'INR';

  static String get defaultTimezone => 'Asia/Kolkata';

  static List<String> get supportedTimezones => [
    'Asia/Kolkata',
    'America/New_York',
    'America/Los_Angeles',
    'Europe/London',
    'Europe/Paris',
    'Asia/Dubai',
    'Asia/Singapore',
    'Australia/Sydney',
  ];
}
