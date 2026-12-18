# منبر الأمة

[![Build Minbar Al Omah APK](https://github.com/asha4021555-web/MinbarAlOmah/actions/workflows/build-apk.yml/badge.svg)](https://github.com/asha4021555-web/MinbarAlOmah/actions/workflows/build-apk.yml)

تطبيق أندرويد عربي لموسوعة خطب الجمعة.

## مبادئ المحتوى
- خطب كاملة: مقدمة، خطبة أولى، خطبة ثانية، ودعاء ختامي.
- إدراج الآيات والأحاديث داخل مواضع الاستدلال في نص الخطبة مع التوثيق.
- عدم تخصيص عبادة أو فضل لشهر أو مناسبة إلا بدليل معتبر.
- ترتيب المناسبات الهجرية مع مراعاة ما ثبت وما هو مختلف فيه.

## الإصدارات
- الإصدار الأول: 1.0.0
- رقم البناء لا يظهر للمستخدم داخل صفحة «حول».
- عند زيادة رقم التصحيح إلى 9 يعود إلى صفر ويزيد رقم الإصدار الأوسط.

## البناء الرسمي
يتطلب إعداد أسرار التوقيع التالية في GitHub Actions:
- ANDROID_KEYSTORE_BASE64
- ANDROID_KEYSTORE_PASSWORD
- ANDROID_KEY_ALIAS
- ANDROID_KEY_PASSWORD

لا يُنتج سير العمل إصدارًا رسميًا إذا كانت بيانات التوقيع ناقصة.
