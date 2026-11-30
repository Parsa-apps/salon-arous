# فعال‌سازی بیلد خودکار APK (یک‌بار، ۳۰ ثانیه)

به دلیل محدودیت permission توکن اتصال، فایل workflow را نمی‌شد مستقیم در `.github/workflows` ساخت.
این فایل عیناً همان workflow است — کافی است جابه‌اش کنید:

```bash
git clone https://github.com/Parsa-apps/salon-arous.git
cd salon-arous
mkdir -p .github/workflows
cp CI/build-apk.yml .github/workflows/build-apk.yml
git add .github/workflows && git commit -m "ci: فعال‌سازی بیلد APK" && git push
```

یا در وب: **Add file → Upload files** مسیر `.github/workflows/` را تایپ کنید و فایل را رها کنید.

بعد از آن هر تگ `v*` به‌صورت خودکار بیلد می‌شود و APKها را در Releases می‌گذارد:
`git tag v0.2.0 && git push origin v0.2.0`
