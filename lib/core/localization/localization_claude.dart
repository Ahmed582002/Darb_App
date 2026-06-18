import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;
  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const delegate = _AppLocalizationsDelegate();

  bool get isArabic => locale.languageCode == 'ar';

  String _t(String ar, String en) => isArabic ? ar : en;

  // ── General ──────────────────────────────────────────────────────────────
  String get appName => _t('درب', 'DARB');
  String get confirm => _t('تأكيد', 'Confirm');
  String get cancel => _t('إلغاء', 'Cancel');
  String get save => _t('حفظ', 'Save');
  String get edit => _t('تعديل', 'Edit');
  String get delete => _t('حذف', 'Delete');
  String get back => _t('رجوع', 'Back');
  String get next => _t('التالي', 'Next');
  String get done => _t('تم', 'Done');
  String get loading => _t('جاري التحميل...', 'Loading...');
  String get retry => _t('إعادة المحاولة', 'Retry');
  String get search => _t('بحث', 'Search');
  String get yes => _t('نعم', 'Yes');
  String get no => _t('لا', 'No');
  String get or => _t('أو', 'Or');
  String get error => _t('خطأ', 'Error');
  String get success => _t('تم بنجاح', 'Success');
  String get unknownError => _t('حدث خطأ غير متوقع', 'An unexpected error occurred');

  // ── Auth ─────────────────────────────────────────────────────────────────
  String get welcomeBack => _t('!أهلاً بعودتك', 'Welcome Back!');
  String get welcomeBackSubtitle => _t('سجّل دخولك لمتابعة رحلاتك', 'Sign in to continue your journey');
  String get createAccountSubtitle => _t('انضم إلينا وابدأ رحلتك الآن', 'Join us and start your journey');
  String get login => _t('تسجيل الدخول', 'Login');
  String get logout => _t('تسجيل الخروج', 'Logout');
  String get register => _t('إنشاء حساب', 'Create Account');
  String get email => _t('البريد الإلكتروني', 'Email');
  String get emailHint => _t('أدخل بريدك الإلكتروني', 'Enter your email');
  String get password => _t('كلمة المرور', 'Password');
  String get passwordHint => _t('٨ أحرف على الأقل', 'Min. 8 characters');
  String get confirmPassword => _t('تأكيد كلمة المرور', 'Confirm Password');
  String get forgotPassword => _t('نسيت كلمة المرور؟', 'Forgot password?');
  String get resetPassword => _t('إعادة تعيين كلمة المرور', 'Reset Password');
  String get dontHaveAccount => _t('ليس لديك حساب؟', "Don't have an account?");
  String get alreadyHaveAccount => _t('لديك حساب بالفعل؟', 'Already have an account?');
  String get phone => _t('رقم الهاتف', 'Phone Number');
  String get phoneHint => _t('أدخل رقم هاتفك', 'Enter your phone number');
  String get fullName => _t('الاسم الكامل', 'Full Name');
  String get fullNameHint => _t('أدخل اسمك الكامل', 'Enter your full name');

  // ── Profile ───────────────────────────────────────────────────────────────
  String get profile => _t('الملف الشخصي', 'Profile');
  String get editProfile => _t('تعديل الملف الشخصي', 'Edit Profile');
  String get personalInfo => _t('المعلومات الشخصية', 'Personal Info');
  String get name => _t('الاسم', 'Name');
  String get role => _t('الدور', 'Role');
  String get roleRider => _t('راكب', 'Rider');
  String get roleDriver => _t('سائق', 'Driver');
  String get memberSince => _t('عضو منذ', 'Member since');
  String get profileUpdated => _t('تم تحديث الملف الشخصي', 'Profile updated');

  // ── Ride ─────────────────────────────────────────────────────────────────
  String get rides => _t('الرحلات', 'Rides');
  String get newRide => _t('رحلة جديدة', 'New Ride');
  String get rideDetails => _t('تفاصيل الرحلة', 'Ride Details');
  String get pickupLocation => _t('موقع الانطلاق', 'Pickup Location');
  String get pickupHint => _t('أدخل موقع الانطلاق', 'Enter pickup location');
  String get destination => _t('الوجهة', 'Destination');
  String get destinationHint => _t('أدخل الوجهة', 'Enter destination');
  String get distance => _t('المسافة', 'Distance');
  String get price => _t('السعر', 'Price');
  String get requestRide => _t('طلب رحلة', 'Request Ride');
  String get cancelRide => _t('إلغاء الرحلة', 'Cancel Ride');
  String get rideHistory => _t('سجل الرحلات', 'Ride History');
  String get noRidesYet => _t('لا توجد رحلات بعد', 'No rides yet');

  // ── Ride Status ───────────────────────────────────────────────────────────
  String get statusSearching => _t('جاري البحث عن سائق...', 'Searching for a driver...');
  String get statusAccepted => _t('تم قبول الرحلة', 'Ride accepted');
  String get statusOnTheWay => _t('السائق في الطريق', 'Driver on the way');
  String get statusInProgress => _t('الرحلة جارية', 'Ride in progress');
  String get statusCompleted => _t('اكتملت الرحلة', 'Ride completed');
  String get statusCancelled => _t('تم إلغاء الرحلة', 'Ride cancelled');

  // ── Payment ───────────────────────────────────────────────────────────────
  String get payments => _t('المدفوعات', 'Payments');
  String get paymentHistory => _t('سجل المدفوعات', 'Payment History');
  String get totalAmount => _t('المبلغ الإجمالي', 'Total Amount');
  String get paymentMethod => _t('طريقة الدفع', 'Payment Method');
  String get cash => _t('نقداً', 'Cash');
  String get card => _t('بطاقة', 'Card');
  String get noPaymentsYet => _t('لا توجد مدفوعات بعد', 'No payments yet');

  // ── Rating ────────────────────────────────────────────────────────────────
  String get ratings => _t('التقييمات', 'Ratings');
  String get rateYourRide => _t('قيّم رحلتك', 'Rate your ride');
  String get rateDriver => _t('قيّم السائق', 'Rate the driver');
  String get yourRating => _t('تقييمك', 'Your Rating');
  String get submitRating => _t('إرسال التقييم', 'Submit Rating');
  String get addComment => _t('أضف تعليقاً (اختياري)', 'Add a comment (optional)');
  String get noRatingsYet => _t('لا توجد تقييمات بعد', 'No ratings yet');

  // ── Navigation ────────────────────────────────────────────────────────────
  String get home => _t('الرئيسية', 'Home');
  String get map => _t('الخريطة', 'Map');
  String get history => _t('السجل', 'History');
  String get settings => _t('الإعدادات', 'Settings');

  // ── Settings ──────────────────────────────────────────────────────────────
  String get language => _t('اللغة', 'Language');
  String get arabic => _t('العربية', 'Arabic');
  String get english => _t('الإنجليزية', 'English');
  String get darkMode => _t('الوضع الداكن', 'Dark Mode');
  String get notifications => _t('الإشعارات', 'Notifications');
  String get about => _t('حول التطبيق', 'About');
  String get version => _t('الإصدار', 'Version');
  String get termsAndConditions => _t('الشروط والأحكام', 'Terms & Conditions');
  String get privacyPolicy => _t('سياسة الخصوصية', 'Privacy Policy');

  // ── Social Auth ───────────────────────────────────────────────────────────
  String get continueText => _t('متابعة', 'Continue');
  String get signUp => _t('إنشاء حساب', 'Sign Up');
  String get logIn => _t('تسجيل الدخول', 'Log In');
  String get orContinueWith => _t('أو تابع عبر', 'OR CONTINUE WITH');
  String get orSignUpWith => _t('أو سجّل عبر', 'OR SIGN UP WITH');
  String get google => _t('جوجل', 'Google');
  String get apple => _t('أبل', 'Apple');

  // ── Forgot Password ───────────────────────────────────────────────────────
  String get forgetPasswordTitle => _t('نسيت كلمة المرور', 'Forget Password');
  String get resetPasswordTitle => _t('إعادة تعيين كلمة المرور', 'Reset Password');
  String get resetPasswordSubtitle => _t('أدخل بريدك الإلكتروني لإعادة تعيين كلمة المرور', 'Enter your email address to reset your password');
  String get emailAddress => _t('البريد الإلكتروني', 'Email Address');
  String get emailAddressHint => _t('name@example.com', 'name@example.com');
  String get sendLink => _t('إرسال الرابط', 'Send Link');
  String get rememberedPassword => _t('تذكرت كلمة المرور؟', 'Remembered your password?');

  // ── OTP Verification ─────────────────────────────────────────────────────
  String get verification => _t('التحقق', 'Verification');
  String get checkYourEmail => _t('تحقق من بريدك الإلكتروني', 'Check your email');
  String get otpSentMessage => _t('لقد أرسلنا رمز التحقق إلى بريدك الإلكتروني', 'We have sent a verification code to your email');
  String get verify => _t('تحقق', 'Verify');
  String get didntReceiveCode => _t('لم تستلم الرمز؟', "Didn't receive the code?");
  String get resendCode => _t('إعادة إرسال الرمز', 'Resend Code');

  // ── New Password ──────────────────────────────────────────────────────────
  String get createNewPassword => _t('إنشاء كلمة مرور جديدة', 'Create a new password');
  String get createNewPasswordSubtitle => _t('أنشئ كلمة مرور جديدة يمكنك تذكرها', 'Create a new password that you can remember');
  String get newPassword => _t('كلمة المرور الجديدة', 'New Password');
  String get repeatPassword => _t('كرر كلمة المرور الجديدة', 'Repeat new password');
  String get eightPlusChars => _t('+٨ أحرف', '8+ characters');
  String get oneSymbol => _t('رمز واحد', '1 symbol');
  String get havingTrouble => _t('هل تواجه مشكلة؟', 'Having trouble?');
  String get contactSupport => _t('تواصل مع الدعم', 'Contact Support');

  // ── Login screen ──────────────────────────────────────────────────────────
  String get phoneOrEmail => _t('رقم الهاتف أو البريد الإلكتروني', 'Phone number or Email');
  String get phoneOrEmailHint => _t('مثال: +966 5XX XXX XXXX أو email@darb.co', 'e.g. +1 (555) 000-0000 or email@darb.co');
  String get enterPassword => _t('أدخل كلمة المرور', 'Enter your password');

  // ── Validation ────────────────────────────────────────────────────────────
  String get fieldRequired => _t('هذا الحقل مطلوب', 'This field is required');
  String get invalidEmail => _t('البريد الإلكتروني غير صالح', 'Invalid email address');
  String get passwordTooShort => _t('كلمة المرور قصيرة جداً', 'Password is too short');
  String get passwordsDoNotMatch => _t('كلمتا المرور غير متطابقتين', 'Passwords do not match');
  String get invalidPhone => _t('رقم الهاتف غير صالح', 'Invalid phone number');
  String get enterValidOtp => _t('أدخل رمز التحقق كاملاً', 'Please enter the complete verification code');
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      ['ar', 'en'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async =>
      AppLocalizations(locale);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
