<div dir="rtl" align="right">

[English](README.md) | [فارسی](README.fa.md)

# Store (فروشگاه کفش)

![Flutter](https://img.shields.io/badge/Flutter-3.50-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-%3E%3D2.17.1-0175C2?logo=dart&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green.svg)

اپلیکیشن موبایل فروشگاه کفش به زبان فارسی نوشته‌شده با فلاتر. این برنامه لیست محصولات و موقعیت شعب فروشگاه را از REST API دریافت می‌کند، از تغییر لحظه‌ای تم روشن و تیره پشتیبانی می‌کند، سبد خرید درون‌حافظه‌ای دارد و شعب فیزیکی فروشگاه را روی Google Maps نمایش می‌دهد.

## اسکرین‌شات‌ها

| صفحه اصلی (روشن) | صفحه اصلی (تیره) | جزئیات محصول | افزودن به سبد خرید |
| :---: | :---: | :---: | :---: |
| <img src="screenshots/Home_Screen.png" width="200" alt="صفحه اصلی در حالت روشن" /> | <img src="screenshots/Dark_Mode.png" width="200" alt="صفحه اصلی در حالت تیره" /> | <img src="screenshots/Description_Screen.png" width="200" alt="صفحه جزئیات محصول" /> | <img src="screenshots/Description_Screen(2).png" width="200" alt="پیام افزودن به سبد خرید" /> |

| سبد خرید | نقشه شعب | صفحه ورود | صفحه خوش‌آمدگویی |
| :---: | :---: | :---: | :---: |
| <img src="screenshots/Shopping_Basket_Page(1).png" width="200" alt="صفحه سبد خرید" /> | <img src="screenshots/Branches_Screen(1).png" width="200" alt="نقشه شعب فروشگاه" /> | <img src="screenshots/SignIn_Screen.png" width="200" alt="صفحه ورود کاربر" /> | <img src="screenshots/Splash_Screen.png" width="200" alt="صفحه Splash" /> |

## امکانات اصلی

- **نمایش شبکه محصولات:** دریافت فهرست کفش‌ها از API (`products_list.json`) با رمزگشایی UTF-8 و نمایش آن‌ها در گرید دو ستونه همراه با آیکون جایگزین (`errorBuilder`) در صورت خطای بارگذاری تصویر.
- **تم روشن و تیره (Light / Dark Mode):** تغییر فوری تم کل اپلیکیشن از طریق دکمه شناور وسط نوار پایین (FAB) بدون ریست شدن وضعیت صفحات.
- **صفحه جزئیات محصول:** نمایش تصویر کامل محصول، قیمت، توضیحات فارسی راست‌به‌چپ و دکمه «افزودن به سبد خرید» همراه با پیام تایید `SnackBar`.
- **سبد خرید:** نمایش کالاهای انتخاب‌شده با امکان افزایش و کاهش تعداد هر آیتم، حذف کالا از سبد و نوار پایینی «پرداخت».
- **نقشه تعاملی شعب فروشگاه:** دریافت مختصات شعب از API (`branches.json`) و نمایش مارکرهای تعاملی روی `GoogleMap` در شهرهای ایران همراه با `InfoWindow` شامل نام شعبه و نام مدیر.
- **صفحه ورود کاربر (Sign In):** ارسال نام کاربری و رمز عبور با درخواست HTTP `POST`، پردازش پاسخ JSON، نمایش پیام خطای سرور در `SnackBar` و انتقال با انیمیشن Scale به صفحه فروشگاه در صورت ورود موفق.
- **فونت سفارشی و انیمیشن‌های ناوبری:** استفاده از فونت فارسی `Vazir` برای متون رابط کاربری و `Varela` برای تیترهای انگلیسی، به همراه ترنزیشن‌های سفارشی `PageRouteBuilder` (از نوع Slide و Scale).

## فناوری‌ها و معماری پروژه

### ساختار پوشه‌بندی

کدهای پروژه درون پوشه `lib/` با ساختار لایه‌ای ساده (Layer-first) دسته‌بندی شده‌اند تا مدل‌ها، داده اشتراکی، صفحات و ویجت‌های قابل استفاده مجدد از هم جدا باشند:

<div dir="ltr" align="left">

```text
lib/
├── main.dart                         # نقطه ورود برنامه، MaterialApp و متغیر سراسری darkNotifier
├── data/
│   └── shopping_basket_data.dart     # Singleton برای نگهداری آیتم‌های سبد خرید در حافظه
├── models/
│   ├── branch.dart                   # مدل اطلاعات شعب (نام، تلفن، مختصات و مدیر)
│   ├── login_response_model.dart     # مدل پاسخ API ورود (result و message)
│   └── product.dart                  # مدل محصول همراه با اصلاح خودکار دامنه لینک تصاویر
├── pages/
│   ├── branches_page.dart            # صفحه نقشه Google Maps و مارکر شعب فروشگاه
│   ├── description_page.dart         # صفحه جزئیات محصول و افزودن به سبد خرید
│   ├── login_page.dart               # فرم ورود و ارسال درخواست POST احراز هویت
│   ├── shopping_basket.dart          # صفحه لیست سبد خرید و دکمه پرداخت
│   └── store_mainmenu_page.dart      # صفحه اصلی گرید محصولات، AppBar و دکمه تغییر تم
├── widgets/
│   ├── shop_bottom_navigator.dart    # نوار پایین با بریدگی (Notched BottomAppBar) و ناوبری
│   └── shopping_basket_item.dart     # کارت هر آیتم در سبد خرید با شمارنده تعداد و حذف
└── examples/
    └── gang.dart                     # فایل نمونه مستقل و ساده فلاتر
```

</div>

### مدیریت وضعیت (State Management)

در این پروژه برای سادگی و پرهیز از پیچیدگی اضافه، از ابزارهای داخلی خود فلاتر به جای کتابخانه‌های جانبی State Management استفاده شده است:

- **`ValueNotifier<bool>` و `ValueListenableBuilder`:** تغییر سراسری `ThemeMode` (روشن/تیره) از طریق `darkNotifier` در `lib/main.dart`.
- **الگوی Singleton (`ShoppingBasketData`):** اشتراک‌گذاری لیست محصولات سبد خرید (`List<Product>`) میان `DescriptionPage` و `ShoppingBasket`.
- **`StatefulWidget` و `setState`:** مدیریت وضعیت محلی هر صفحه مانند لیست محصولات دریافتی، مارکرهای نقشه، کنترلرهای فرم ورود و تعداد هر آیتم در سبد خرید.

### پکیج‌های اصلی (`pubspec.yaml`)

| پکیج | کاربرد |
| :--- | :--- |
| `http` (`^0.13.5`) | ارسال درخواست‌های `GET` برای محصولات و شعب و درخواست `POST` برای ورود |
| `google_maps_flutter` (`^2.2.3`) | نمایش نقشه تعاملی گوگل و مارکر شعب فروشگاه |
| `material_ui` / `cupertino_ui` | ویجت‌های رابط کاربری Material و Cupertino |
| `cupertino_icons` (`^1.0.2`) | مجموعه آیکون‌های سبک iOS |
| `flutter_map` (`^2.2.0`) | افزوده‌شده در `pubspec.yaml` برای تست احتمالی نقشه‌های OpenStreetMap |
| `flutter_lints` (`^2.0.0`) | قوانین تحلیل ایستای کد (`analysis_options.yaml`) |

### پیکربندی بیلد اندروید

بخش اندروید پروژه به ساختار جدید Gradle Kotlin DSL (`.kts`) مهاجرت داده شده و با Gradle 9.5.0، Android Gradle Plugin 9.3.1، Kotlin 2.4.20 و هدف سازگاری Java 17 پیکربندی شده است.

## راه‌اندازی و اجرای پروژه

### پیش‌نیازها

- Flutter SDK (تست‌شده روی Flutter 3.50.0 و Dart 3.14.0؛ محدوده تعریف‌شده در `pubspec.yaml`: نسخه Dart `>=2.17.1 <3.0.0`)
- Android Studio یا VS Code همراه با افزونه‌های Flutter و Dart
- Java 17 یا بالاتر (برای بیلد اندروید)
- امولیتور اندروید، شبیه‌ساز iOS یا دستگاه فیزیکی متصل

### مراحل نصب و اجرا

۱. مخزن پروژه را کلون کنید:

<div dir="ltr" align="left">

```bash
git clone https://github.com/mehrshadkhv/Store.git
cd Store
```

</div>

۲. وابستگی‌های فلاتر را نصب کنید:

<div dir="ltr" align="left">

```bash
flutter pub get
```

</div>

۳. *(اختیاری برای بخش نقشه)* در صورت نیاز، کلید Google Maps API اختصاصی خود را در فایل `android/app/src/main/AndroidManifest.xml` در بخش `com.google.android.geo.API_KEY` (و برای iOS در `ios/Runner/AppDelegate.swift`) جایگزین کنید.

۴. پروژه را با آنالایزر بررسی کنید (این پروژه نیازی به تولید کد یا اجرای `build_runner` ندارد):

<div dir="ltr" align="left">

```bash
flutter analyze
```

</div>

۵. اپلیکیشن را روی دستگاه یا امولیتور اجرا کنید:

<div dir="ltr" align="left">

```bash
flutter run
```

</div>

## لایسنس

این پروژه تحت مجوز MIT منتشر شده است. برای جزئیات بیشتر فایل [LICENSE](LICENSE) را ببینید.

</div>
