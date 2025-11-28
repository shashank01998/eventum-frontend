import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefHelper {
  static const String token = 'token';
  static const String name = 'name';
  static const String uId = 'uid';
  static const String userType = 'userType';
  
  // Organization context keys
  static const String adminToken = 'admin_token';
  static const String orgId = 'org_id';
  static const String subdomain = 'subdomain';
  static const String selectedCurrency = 'selected_currency';

  // For plain-text data
  Future<void> set(String key, dynamic value) async {
    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();
    if (value is bool) {
      sharedPreferences.setBool(key, value);
    } else if (value is String) {
      sharedPreferences.setString(key, value);
    } else if (value is double) {
      sharedPreferences.setDouble(key, value);
    } else if (value is int) {
      sharedPreferences.setInt(key, value);
    }
  }

  Future<bool> get(String key, {dynamic defaultValue}) async {
    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();
    return sharedPreferences.get(key) ?? defaultValue;
  }

  getData(String key, {dynamic defaultValue}) async {
    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();
    return sharedPreferences.get(key) ?? defaultValue;
  }

  clear() async {
    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();
    sharedPreferences.clear();
  }

  // Organization context methods
  
  /// Save admin token (received after org creation)
  static Future<void> saveAdminToken(String tokenValue) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(adminToken, tokenValue);
  }

  /// Get admin token
  static Future<String?> getAdminToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(adminToken);
  }

  /// Save organization context
  static Future<void> saveOrgContext({
    required String organizationId,
    required String subdomainValue,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(orgId, organizationId);
    await prefs.setString(subdomain, subdomainValue);
  }

  /// Get organization ID
  static Future<String?> getOrgId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(orgId);
  }

  /// Get subdomain
  static Future<String?> getSubdomain() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(subdomain);
  }

  /// Clear organization context
  static Future<void> clearOrgContext() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(orgId);
    await prefs.remove(subdomain);
    await prefs.remove(adminToken);
  }

  /// Save access token (existing functionality with static method)
  static Future<void> saveAccessToken(String tokenValue) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(token, tokenValue);
  }

  /// Get access token
  static Future<String?> getAccessToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(token);
  }

  /// Save selected currency
  static Future<void> saveSelectedCurrency(String currency) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(selectedCurrency, currency);
  }

  /// Get selected currency
  static Future<String?> getSelectedCurrency() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(selectedCurrency);
  }

  /// Check if user is logged in
  static Future<bool> isLoggedIn() async {
    final tokenValue = await getAccessToken();
    return tokenValue != null && tokenValue.isNotEmpty;
  }

  /// Check if organization context is set
  static Future<bool> hasOrgContext() async {
    final orgIdValue = await getOrgId();
    final subdomainValue = await getSubdomain();
    return orgIdValue != null && subdomainValue != null;
  }

  /// Save user details
  static Future<void> saveUserDetails({
    required String userName,
    required String userId,
    required String userTypeValue,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(name, userName);
    await prefs.setString(uId, userId);
    await prefs.setString(userType, userTypeValue);
  }

  /// Get user name
  static Future<String?> getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(name);
  }

  /// Get user ID
  static Future<String?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(uId);
  }

  /// Get user type
  static Future<String?> getUserType() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(userType);
  }

  /// Clear all stored data
  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
