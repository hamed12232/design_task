# Saree3 Food Delivery Home Screen

A premium, pixel-perfect Flutter implementation of a food delivery home screen, designed exactly to Figma specifications. The application supports dual-language localization (Arabic & English) with reactive layout mirroring, exact color matching, and custom typography.

---

## 📱 Features

The home screen contains the following components, styled to match the design mockups precisely:

1. **City / Header Section**: 
   * Displays the current city and area ("طنطا، منطقة الاستاد" / "Tanta, Stadium area").
   * Includes a clickable **Language Toggle** ("تغيير" / "Change") that switches the app locale reactively.
2. **Search & Cart Section**:
   * A clean search bar with an custom search icon.
   * A reactive cart icon badge showing the number of items (`50`) and the current cart total.
3. **Promo Slider**:
   * Auto-scrolls and slides to the next banner every 2 seconds.
   * Supports manual swiping gestures by the user.
   * Features dynamically animated dot indicators at the bottom that slide and expand to highlight the active page.
4. **Categories Section**:
   * A dynamic horizontal list displaying categories with customized high-quality photographic assets and titles.
5. **Reorder Section**:
   * Lists recent orders with brand images (Mandi House golden dome / Saree3 Logo), titles, descriptions, and a quick reorder button.
6. **Most Ordered Section**:
   * Showcases popular food items with full metadata: Rating, outline star icon, price, delivery motorcycle icon, prep time, and 24h timer icon, ordered exactly like the design.
7. **"You May Love" Section**:
   * Displays recommended meals with current and discounted prices (line-through), and the restaurant name alongside its corresponding round brand logo.

---

## 🌐 Localization (RTL & LTR)

The app is fully localized in **Arabic (ar)** and **English (en)** using the `easy_localization` package:
* Layout automatically mirrors depending on the selected language (RTL for Arabic, LTR for English).
* All translation strings are bound dynamically via `context.tr()` to guarantee instantaneous, reactive updates across all widgets.

---

## 🎨 Design System & Aesthetics

* **Color Palette**: All color variables inside `AppColors` are mapped directly to Figma design hex codes, including semantic colors (Primary Teal `0xFF007A7B`, Accent Orange `0xFFFEA02F`) and specific opacity layers (e.g., `white90`, `black12`, `black16`).
* **Typography**: Integrated the **Tajawal** Google Font globally inside `AppTheme`. Key styles are tailored exactly to Figma specifications:
  * `titleLarge` (Headers/Sections): `23.sp`, Weight 400 (Regular), Height 1.0, Letter Spacing 0.02em.
  * `titleMedium` (Card Titles): `16.sp`, Weight 400 (Regular), Height 1.0, Letter Spacing 0.01em.
  * `bodyLarge` (Restaurant Info): `14.sp`, Weight 500 (Medium), Height 1.0, Letter Spacing -0.03em.
* **Responsive Layout**: Powered by `flutter_screenutil` using a design draft size of `375x852` to ensure a consistent experience across all screen sizes.

---

## 🛠️ Tech Stack & Architecture

* **Core**: Flutter SDK, Dart.
* **Layout & Responsiveness**: `flutter_screenutil`.
* **Localization**: `easy_localization`.
* **Icons**: `flutter_svg`, Material Icons.
* **Fonts**: `google_fonts` (Tajawal).
* **Architecture**: Simple, modular static-data presentation layer. Heavy UI widgets (like the PageView promo slider) are self-contained `StatefulWidgets` to keep state localized and high-performing.

---

## 🚀 Getting Started

To run this project locally, make sure you have the Flutter SDK installed.

1. Clone the repository and navigate to the project directory.
2. Fetch the package dependencies:
   ```bash
   flutter pub get
   ```
3. Run the application:
   ```bash
   flutter run
   ```
4. To test localization transitions, simply click on the **تغيير / Change** button in the top app bar!
