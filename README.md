# Burhanuddin Ahmed — Premium Flutter Developer Portfolio

A responsive, high-fidelity developer portfolio website designed with a dark-and-gold tech theme showcasing expert Flutter development competencies.

---

## 🚀 Key Features

- **Stylized Programmer Avatar**: Custom black-and-gold vector illustration capturing a high-tech developer aesthetic.
- **Interactive Device Mockups**: Fully responsive, simulated hardware frames representing mobile devices (phones) and web browsers.
- **Outer Gallery Navigation**: PageView controllers linked to left and right arrow buttons placed outside the mockups (adaptive layout: sidebar on desktop, bottom-stacked on mobile) with dynamic page indicator dots.
- **Full Mobile Responsiveness**: 
  - Adaptive skills layout that switches to height-dynamic lists on mobile viewports to prevent any RenderFlex layout overflows.
  - Flexible text wrappers and call-to-action wraps preventing button clipping.
- **Rich Aesthetic Micro-Animations**: Smooth entry animations using `flutter_animate` and typing typewriter hooks.

---

## 📱 Showcased Projects

### 1. FMB Fifty3 (Mobile)
A Dawoodi Bohra community-exclusive platform. Allows simple, direct access to upcoming meals, one-touch RSVP, and profile management.
* **Tech Stack**: Flutter, Dart, BLoC, Hive, Dio, Retrofit, GetIt

### 2. BillFlow (Mobile)
A clean, offline-first billing and invoicing management application. Supports PDF generation, payment logs, and receipt sharing.
* **Tech Stack**: Flutter, Dart, Provider, SQLite, PDF Creator, Share Plus

### 3. SwiftCart (Mobile)
An elegant e-commerce mock client application displaying product catalogs, cart state management, and checkout.
* **Tech Stack**: Flutter, Dart, Provider, SQLite, E-Commerce

### 4. Quran Search (Mobile)
A specialized text-searching application for verses of the Holy Quran with translations and bookmarks.
* **Tech Stack**: Flutter, Dart, Provider, SQLite, Text Search

---

## 🛠️ Project Structure

```bash
lib/
├── core/
│   ├── constants/    # Theme and global constants
│   ├── theme/        # Dark-and-Gold color schema (AppTheme)
│   ├── utils/        # Launchers and helpers
│   └── widgets/      # Particle Background, Responsive Layout Builder
└── features/
    └── home/
        └── presentation/
            ├── pages/    # HomePage layout holding sections
            └── widgets/  # Navbar, Hero, About, Skills, Projects, and Footer
```

---

## 💻 Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Stable Channel)
- Google Chrome (or a local web browser)

### Run Locally
1. Clone the project or open the project folder in your terminal.
2. Fetch dependencies:
   ```bash
   flutter pub get
   ```
3. Run the web development server on port `8084`:
   ```bash
   flutter run -d chrome --web-port 8084 --web-hostname 127.0.0.1
   ```
4. Open your browser and navigate to `http://127.0.0.1:8084/`.
