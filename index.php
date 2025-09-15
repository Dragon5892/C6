<?php
/**
 * ملف البداية الرئيسي للبوت التعليمي الذكي
 * Entry Point for Educational Smart Bot
 */

// تحديد الوصول
define('EDUCATION_BOT_ACCESS', true);

// التوجه إلى ملف HTML الرئيسي أو API حسب الطلب
if (isset($_GET['api'])) {
    // إذا كان الطلب للـ API
    require_once 'backend/api/api.php';
} else {
    // عرض الواجهة الرئيسية
    require_once 'index.html';
}
?>