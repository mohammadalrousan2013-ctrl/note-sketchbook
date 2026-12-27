# Note & Sketchbook

Professional Flutter notebook and sketchbook for Android.

## Approved product decisions
- Professional Navy & Turquoise interface
- Full drawing-tool roadmap
- Offline-first local storage plus optional cloud sync
- Full and Dev editions

## Build locally
```bash
flutter pub get
flutter create --platforms=android --org com.noteand.sketchbook --project-name note_sketchbook .
flutter build apk --release
```

The GitHub Actions workflow builds Full and Dev APK artifacts. This is an early MVP: local persistence, PDF annotation, cloud sync, layers and lasso selection remain on the implementation roadmap.

See IMPLEMENTATION_SPEC.md for the complete v1 scope.
