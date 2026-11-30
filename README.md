# سالن عروس — اپلیکیشن اندروید وایت‌لیبل (SaaS)

Flutter 3.24 · سه نقش در یک کدبیس: **مشتری، هنرمند، مدیر سالن**

## APK آماده
**v0.1.0** بیلد شده و با keystore اختصاصی «Parsa Apps» امضا شده است — مستقیم روی گوشی نصب می‌شود (اجرا روی منبع ناشناخته را فعال کنید). در این ریپو فعلاً دستی به Releases پیوست می‌شود؛ با فعال‌سازی CI (پایین) از این پس خودکار.

## فعال‌سازی بیلد خودکار (یک‌بار، ۳۰ ثانیه)
به دلیل محدودیت scope توکن اتصال، فایل `.github/workflows/build-apk.yml` را نمی‌شد از API ساخت — عینکش در `CI/build-apk.yml` هست:
```bash
mkdir -p .github/workflows && cp CI/build-apk.yml .github/workflows/ && git add .github/workflows && git commit -m "ci: build-apk" && git push
git tag v0.1.0 && git push origin v0.1.0   # بیلد + پیوست APK به ریلیز، خودکار
```

## ساخت محلی
```bash
flutter create --platforms=android --org ir.parsaapps --project-name salon_arous .
flutter pub get
flutter build apk --release --target-platform android-arm64   # ~۷.۵MB
```

## وایت‌لیبل هر سالن
```bash
flutter build apk --release \
  --dart-define=BRAND_NAME="آرا" \
  --dart-define=BRAND_LATIN="ARA BRIDAL ATELIER" \
  --dart-define=BRAND_PHONE="۰۲۱۲۲۸۸۴۴۵۵" \
  '--dart-define=WINE=0xFF5A162B'
```

## ساختار
```
lib/core/    models · theme · store (منطق رزرو/کمیسیون/چت/مارکت)
lib/features/ client_home booking gallery journey profile marketplace chat_sheet artists_tab admin_shell
CI/          قالب workflow بیلد APK + راهنما
docs/        roadmap
```

## اتصال بک‌اند
کامنت‌های `// REAL:`: `GET /roster/free` · `POST /slots/lock` + درگاه · `POST /orders/create` · پوش/SMS · چت LLM · try-on.

## فایل‌های حساس
`signing/*` و `android/key.properties` را **هرگز** کامیت نکنید (در .gitignore هستند). keystore و رمزها را جای امنی نگه دارید.
