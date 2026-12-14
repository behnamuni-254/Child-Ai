# CHILD AI — Android v0.1 starter

این بسته سورس اولیه رابط اندروید/چندپلتفرمی CHILD AI است؛ APK از پیش کامپایل‌شده نیست.

## ساخت APK با GitHub Actions
1. محتویات این پوشه را در ریشه مخزن `behnamuni-254/child-ai` بارگذاری کن.
2. تغییرات را در شاخه `main` ثبت کن.
3. در GitHub وارد بخش **Actions** شو.
4. گردش‌کار **Build Android APK** را باز کن و در صورت نیاز روی **Run workflow** بزن.
5. پس از موفقیت، از بخش Artifacts فایل `child-ai-android-apk` را دریافت کن.

## اتصال به سرور
در حال حاضر رابط در حالت نمایشی کار می‌کند. برای اتصال واقعی باید یک API امن با HTTPS داشته باشی که:
- مسیر `POST /chat` را ارائه کند.
- ورودی JSON مانند `{"message":"سلام"}` بگیرد.
- خروجی JSON مانند `{"response":"پاسخ"}` برگرداند.

برای ساخت با آدرس سرور:
`flutter build apk --release --dart-define=CHILD_AI_API_URL=https://YOUR-DOMAIN`

به جای `YOUR-DOMAIN` آدرس واقعی API قرار می‌گیرد. تا قبل از راه‌اندازی و آزمایش سرور، برنامه پاسخ هوش مصنوعی واقعی تولید نمی‌کند.

## نیازمندی‌ها
Flutter stable و Android SDK برای ساخت محلی. فایل workflow ساخت را در GitHub Actions انجام می‌دهد.
