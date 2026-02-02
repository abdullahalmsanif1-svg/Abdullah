import 'package:get/get.dart';

class MyTrans extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'ar': {
      'app_name': 'كير كار برو',
      'login': 'تسجيل الدخول',
      'signup': 'إنشاء حساب جديد',
      'user': 'اسم المستخدم',
      'pass': 'كلمة المرور',
      'add': 'إضافة سيارة',
      'garage_empty': 'لا توجد سيارات في الجراج',
      'profile': 'الملف الشخصي',
      'logout': 'خروج',
      'lang': 'English',
      'developer': 'المطور: م. عبدالله المصنف',
      'success': 'تم إنشاء الحساب بنجاح',
      'error': 'خطأ',
      'check_data': 'تأكد من البيانات',
      'add_to_garage': 'إضافة للجراج',
    },
    'en': {
      'app_name': 'Care Car Pro',
      'login': 'Login',
      'signup': 'Create Account',
      'user': 'Username',
      'pass': 'Password',
      'add': 'Add Car',
      'garage_empty': 'No cars in garage',
      'profile': 'Profile',
      'logout': 'Logout',
      'lang': 'العربية',
      'developer': 'Dev: Eng. Abdullah Al-Musannaf',
      'success': 'Account Created Successfully',
      'error': 'Error',
      'check_data': 'Check credentials',
      'add_to_garage': 'Add to Garage',
    }
  };
}