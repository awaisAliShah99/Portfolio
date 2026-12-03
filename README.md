# Awais Ali Shah — Developer Portfolio

Responsive, dark-theme Flutter Web portfolio for a Computer Science student
focused on Java, Spring Boot, Flutter, and data engineering.

## Run locally

```powershell
flutter pub get
flutter run -d chrome
```

## Build for the web

```powershell
flutter build web
```

## Personal assets and contact links

- Add the portrait at `assets/images/profile.jpg`. The existing portrait
  placeholder is automatically replaced when the asset is present.
- Add the résumé at `assets/resume/resume.pdf`. The résumé action becomes
  available automatically when the asset is present.
- Contact details are configured in
  `lib/core/constants/app_constants.dart`.
- Project descriptions, technology stacks, and GitHub/demo links are maintained in
  `lib/data/repositories/portfolio_repository.dart`.

The asset directories are already declared in `pubspec.yaml`; adding the
portrait and résumé does not require UI code changes.
