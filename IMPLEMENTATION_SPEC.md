# Note & Sketchbook — Implementation Specification

## Approved decisions
- Product: Note & Sketchbook
- Platform: Android, phone and tablet layouts
- Framework: Flutter
- Design: Professional Navy & Turquoise
- Drawing: Full toolset
- Storage: Offline local storage + optional cloud synchronization
- Editions: Full/open and Dev

## Main modules
1. Home dashboard and notebook library
2. Notebook editor and page management
3. Drawing canvas: pen, highlighter, eraser, color, stroke width, undo/redo
4. Advanced editor roadmap: lasso, shape recognition, layers, image objects, stylus pressure and palm rejection
5. Daily/weekly/monthly planner and tasks
6. PDF import, annotation and export
7. Local backup, restore and opt-in cloud sync
8. Templates: blank, ruled, grid, dotted, study and planner pages
9. Settings, language and theme

## Architecture
- Flutter Material 3 presentation
- Feature-first organization
- SQLite/Drift local data layer
- App-managed file storage for images and PDFs
- Repository abstraction for cloud provider integration
- PDF export/import service
- Versioned backup archive

## Privacy and reliability
- Core notebook editing works offline
- Autosave and crash recovery
- No cloud transfer without user consent
- Never commit API keys, signing keys or passwords
- Conflict-aware sync; never silently overwrite newer content

## v1 acceptance criteria
- Create, rename and open notebooks
- Create pages with blank/ruled/grid backgrounds
- Draw with pen/highlighter/eraser and select color/width
- Undo/redo and clear page
- Persist pages locally and restore after app restart
- Add planner tasks
- Import and place images
- Import/annotate/export PDF
- Backup and restore
- Build and install Full and Dev APKs on Android

## Release note
The first repository commit is an MVP scaffold. The complete v1 requirements above are targets, not claims that every feature is already implemented.
