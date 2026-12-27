# GetX News App

The news project from the Codivex GetX course, built with Flutter and GetX 4.7.3.

## What it does

- Loads the current top stories from the public Hacker News API (`https://hacker-news.firebaseio.com/v0`)
- Top-stories list with pull-to-refresh and error/empty states
- Story details screen
- Arabic and English strings (Arabic is right-to-left)
- Clean architecture folders: `features/news/{data,domain,presentation}` with a remote data source, repository, entity, controller and binding

## Run

```
flutter pub get
flutter run
```

No API key is needed: the Hacker News API is open.

## Tests

```
flutter test
```

## Android project

The `android/` folder here was regenerated from a standard Flutter template, not exported with the original course project, so it has not been build-verified. If it gives you trouble, delete `android/` and run `flutter create .` in the project root to regenerate the platform folders for your own Flutter version.

```
flutter pub get
flutter run
```
