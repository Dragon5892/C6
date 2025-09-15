# البوت التعليمي الذكي باللغة العربية

## نظام بوت تعليمي متكامل مع دعم الذكاء الاصطناعي

### 🚀 المميزات الرئيسية

- ✅ دعم كامل للغة العربية مع واجهة RTL
- 🤖 تكامل مع Gemini AI للإجابات الذكية  
- 📚 البحث في محتوى الكتب أولاً ثم استخدام AI
- 📄 دعم ملفات PDF و Word مع استخراج النصوص
- 👨‍💻 لوحة تحكم شاملة للمطور
- 💬 حفظ وتتبع جميع المحادثات
- 🔒 نظام حماية وأمان متقدم
- 📱 واجهة متجاوبة تدعم جميع الأجهزة

---

## 📋 متطلبات النظام

### الخادم (Server Requirements)
- **PHP**: الإصدار 7.4 أو أحدث
- **MySQL**: الإصدار 5.7 أو أحدث
- **Apache/Nginx**: خادم ويب
- **Composer**: لإدارة التبعيات

### الامتدادات المطلوبة (PHP Extensions)
```bash
- php-pdo
- php-pdo-mysql  
- php-json
- php-curl
- php-fileinfo
- php-zip
- php-gd (اختياري للصور)
```

---

## 🔧 التثبيت والإعداد

### الخطوة 1: رفع الملفات
```bash
# استخراج الأرشيف
unzip educational-bot-arabic.zip

# رفع الملفات إلى خادم الويب
cp -r educational-bot/* /var/www/html/
```

### الخطوة 2: إعداد قاعدة البيانات
```sql
-- إنشاء قاعدة البيانات
CREATE DATABASE educational_bot CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- إنشاء مستخدم جديد (اختياري)
CREATE USER 'bot_user'@'localhost' IDENTIFIED BY 'secure_password';
GRANT ALL PRIVILEGES ON educational_bot.* TO 'bot_user'@'localhost';
FLUSH PRIVILEGES;

-- استيراد الجداول
mysql -u root -p educational_bot < database_structure.sql
```

### الخطوة 3: تثبيت التبعيات
```bash
# الانتقال إلى مجلد المشروع
cd /var/www/html/

# تثبيت التبعيات باستخدام Composer
composer install --no-dev --optimize-autoloader
```

### الخطوة 4: إعداد التكوين
```bash
# نسخ وتعديل ملف التكوين
cp backend/config/config.php.example backend/config/config.php
nano backend/config/config.php
```

### إعدادات ملف التكوين (config.php):
```php
// إعدادات قاعدة البيانات
define('DB_HOST', 'localhost');
define('DB_NAME', 'educational_bot');
define('DB_USER', 'bot_user');
define('DB_PASS', 'secure_password');

// مفتاح Gemini AI
define('GEMINI_API_KEY', 'your_gemini_api_key_here');

// مسار الملفات
define('UPLOAD_PATH', '/var/www/html/uploads/');

// إعدادات الحماية
define('ADMIN_USERNAME', 'admin');
define('ADMIN_PASSWORD', 'admin123'); // يُنصح بتغييره
```

### الخطوة 5: إعداد صلاحيات المجلدات
```bash
# إعداد صلاحيات مجلد الرفع
mkdir -p uploads/
chmod 755 uploads/
chown www-data:www-data uploads/

# إعداد صلاحيات ملفات PHP
chmod 644 *.php
chmod 755 backend/
```

---

## 🔑 الحصول على مفتاح Gemini AI

1. زيارة [Google AI Studio](https://makersuite.google.com/app/apikey)
2. تسجيل الدخول بحساب Google
3. إنشاء مفتاح API جديد
4. نسخ المفتاح وإضافته في ملف التكوين

---

## 🎯 كيفية الاستخدام

### للطلاب:
1. فتح الموقع في المتصفح
2. اختيار الفرقة والترم والقسم
3. طرح الأسئلة في صندوق الدردشة
4. الحصول على إجابات فورية

### للمطورين/المديرين:
1. الضغط على "لوحة التحكم" 
2. تسجيل الدخول بالبيانات:
   - اسم المستخدم: admin
   - كلمة المرور: admin123 (يُنصح بتغييرها)

#### إضافة البيانات:
- **إضافة فرقة جديدة**: اسم الفرقة + الوصف
- **إضافة ترم جديد**: رقم الترم + اسم الفرقة
- **إضافة قسم جديد**: اسم القسم + الوصف

#### رفع الملفات:
1. اختيار ملف PDF أو Word
2. كتابة عنوان الملف
3. اختيار الأقسام المراد ربط الملف بها
4. الضغط على "رفع الملف"

#### مراقبة المحادثات:
- عرض جميع المحادثات
- البحث في المحادثات
- إحصائيات الاستخدام

---

## 🔧 الصيانة والتحديث

### النسخ الاحتياطي:
```bash
# نسخ احتياطي لقاعدة البيانات
mysqldump -u root -p educational_bot > backup_$(date +%Y%m%d).sql

# نسخ احتياطي للملفات المرفوعة
tar -czf uploads_backup_$(date +%Y%m%d).tar.gz uploads/
```

### تنظيف السجلات:
```sql
-- حذف السجلات الأقدم من شهر
DELETE FROM system_logs WHERE created_at < DATE_SUB(NOW(), INTERVAL 1 MONTH);

-- حذف المحادثات الأقدم من 6 أشهر  
DELETE FROM conversations WHERE created_at < DATE_SUB(NOW(), INTERVAL 6 MONTH);
```

### مراقبة الأداء:
```bash
# مراقبة مساحة التخزين
df -h

# مراقبة استخدام MySQL
SHOW PROCESSLIST;

# فحص سجلات الأخطاء
tail -f /var/log/apache2/error.log
```

---

## 🐛 حل المشاكل الشائعة

### مشكلة: لا يمكن رفع الملفات
**الحل:**
```bash
# فحص صلاحيات المجلد
ls -la uploads/

# تعديل الصلاحيات
chmod 755 uploads/
chown www-data:www-data uploads/

# فحص إعدادات PHP
php -i | grep upload_max_filesize
```

### مشكلة: خطأ في الاتصال بقاعدة البيانات  
**الحل:**
```bash
# فحص حالة MySQL
systemctl status mysql

# فحص إعدادات الاتصال
mysql -u bot_user -p educational_bot
```

### مشكلة: لا تعمل واجهة Gemini AI
**الحل:**
1. التأكد من صحة مفتاح API
2. فحص الاتصال بالإنترنت
3. مراجعة سجلات الأخطاء

### مشكلة: عدم ظهور النصوص العربية بشكل صحيح
**الحل:**
```sql
-- تأكد من إعداد UTF-8
ALTER DATABASE educational_bot CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

---

## 📁 هيكل المشروع

```
educational-bot/
├── index.html                  # الواجهة الرئيسية
├── composer.json              # إعدادات Composer
├── database_structure.sql     # هيكل قاعدة البيانات
├── backend/
│   ├── config/
│   │   └── config.php        # ملف التكوين
│   ├── classes/
│   │   ├── Database.php      # إدارة قاعدة البيانات
│   │   ├── Security.php      # نظام الحماية
│   │   ├── FileProcessor.php # معالجة الملفات
│   │   └── GeminiAI.php      # تكامل Gemini AI
│   └── api/
│       └── api.php           # واجهة API
├── frontend/
│   ├── css/
│   │   └── style.css         # التنسيقات
│   └── js/
│       └── app.js            # البرمجة النصية
└── uploads/                  # مجلد الملفات المرفوعة
```

---

## 🔒 إرشادات الأمان

### كلمات المرور:
- تغيير كلمة مرور المدير الافتراضية
- استخدام كلمات مرور قوية
- تحديث كلمات المرور دورياً

### حماية الملفات:
```bash
# حماية ملف التكوين
chmod 600 backend/config/config.php

# منع الوصول المباشر للملفات الحساسة
echo "Deny from all" > backend/.htaccess
```

### تحديث الحماية:
- تحديث PHP وMySQL باستمرار
- مراقبة سجلات الأمان
- فحص الثغرات الأمنية

---

## 📞 الدعم والتواصل

- **الوثائق التقنية**: متوفرة في ملفات المشروع
- **المشاكل التقنية**: فحص سجلات الأخطاء أولاً
- **التحديثات**: متابعة المشروع على GitHub

---

## 📄 الترخيص

هذا المشروع مرخص تحت رخصة MIT - انظر ملف LICENSE للتفاصيل.

---

## 🙏 شكر وتقدير

- فريق Google لواجهة Gemini AI
- مطوري مكتبات PHP المستخدمة
- مجتمع المطورين العرب

---

*تم تطوير هذا النظام لخدمة التعليم باللغة العربية ودعم الطلاب في رحلتهم التعليمية.*
