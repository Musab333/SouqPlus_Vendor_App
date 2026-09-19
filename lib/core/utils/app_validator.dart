class AppValidator {
  AppValidator._();

  static String? requiredField(
    String? value, {
    String fieldName = 'الحقل',
  }) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName مطلوب';
    }
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'البريد الإلكتروني مطلوب';
    }
    final emailRegex = RegExp(r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value.trim())) {
      return 'يرجى إدخال بريد إلكتروني صحيح';
    }
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'كلمة المرور مطلوبة';
    }
    if (value.trim().length < 6) {
      return 'يجب أن تكون كلمة المرور 6 أحرف على الأقل';
    }
    return null;
  }

  static String? phone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'رقم الهاتف مطلوب';
    }
    if (value.trim().length < 9) {
      return 'يرجى إدخال رقم هاتف صحيح';
    }
    return null;
  }

  static String? username(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'اسم المستخدم مطلوب';
    }
    if (value.trim().length < 3) {
      return 'يجب أن يكون اسم المستخدم 3 أحرف على الأقل';
    }
    return null;
  }

  static String? fullName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'الاسم الكامل مطلوب';
    }
    if (value.trim().length < 3) {
      return 'يجب أن يكون الاسم 3 أحرف على الأقل';
    }
    return null;
  }

  static String? login(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'البريد الإلكتروني أو رقم الهاتف مطلوب';
    }
    return null;
  }

  static String? confirmPassword({
    required String? password,
    required String? confirmPassword,
  }) {
    if (confirmPassword == null || confirmPassword.trim().isEmpty) {
      return 'تأكيد كلمة المرور مطلوب';
    }
    if (password != confirmPassword) {
      return 'كلمتا المرور غير متطابقتين';
    }
    return null;
  }

  static String? price(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'السعر مطلوب';
    }
    if (double.tryParse(value.trim()) == null) {
      return 'يرجى إدخال سعر صحيح';
    }
    if (double.parse(value.trim()) <= 0) {
      return 'يجب أن يكون السعر أكبر من صفر';
    }
    return null;
  }

  static String? quantity(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'الكمية مطلوبة';
    }
    if (int.tryParse(value.trim()) == null) {
      return 'يرجى إدخال كمية صحيحة';
    }
    if (int.parse(value.trim()) < 0) {
      return 'يجب أن تكون الكمية صفراً أو أكثر';
    }
    return null;
  }

  static String? storeName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'اسم المتجر مطلوب';
    }
    if (value.trim().length < 3) {
      return 'يجب أن يكون اسم المتجر 3 أحرف على الأقل';
    }
    return null;
  }

  static String? city(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'المدينة مطلوبة';
    }
    return null;
  }

  static String? address(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'العنوان مطلوب';
    }
    return null;
  }
}