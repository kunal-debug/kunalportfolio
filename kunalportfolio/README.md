# Kunal Portfolio (Flutter Web)

Modern single-page portfolio website for **Kunal Pangare**, built with Flutter and optimized for web responsiveness, performance, and clean modular architecture.

## Tech Stack

- Flutter (latest stable)
- Provider (state management)
- Google Fonts
- flutter_animate
- url_launcher

## Features

- Dark, glassmorphism-inspired UI
- Responsive layouts for mobile, tablet, and desktop
- Single-page smooth scrolling navigation
- Animated section transitions and hover effects
- Reusable widgets:
  - Custom App Bar
  - Section Wrapper
  - Project Card
  - Skill Chip
  - Experience Timeline
- SEO-friendly web metadata in `web/index.html`
- Resume download CTA and social/contact actions

## Project Structure

```text
lib/
  core/
    constants/
    theme/
  features/portfolio/
    data/
    domain/models/
    presentation/
      pages/
      providers/
      widgets/
  shared/widgets/
```

## Run Locally

```bash
flutter pub get
flutter run -d chrome
```

## Production Build

```bash
flutter build web --release
```

Web output is generated at `build/web`.

## Deploy to Firebase Hosting

1. Install Firebase CLI:

   ```bash
   npm install -g firebase-tools
   ```

2. Login:

   ```bash
   firebase login
   ```

3. Initialize Hosting from project root:

   ```bash
   firebase init hosting
   ```

   Use:
   - Public directory: `build/web`
   - Configure as single-page app: `Yes`
   - Overwrite `index.html`: `No`

4. Build and deploy:

   ```bash
   flutter build web --release
   firebase deploy
   ```

## Content Customization

Update personal data, social links, and resume URL in:

- `lib/features/portfolio/data/portfolio_data.dart`
