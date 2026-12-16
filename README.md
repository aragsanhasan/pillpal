# PillPal

Never run out of medicine unnoticed.

## Problem
People notice an empty bottle only when a dose is due.

## What makes it smart
Calculates days of supply left and flags refills. Not medical advice.

## Run
The platform folders are not included. Generate them once, then run:
```
flutter create .
flutter pub get
flutter run
```
Tests: `flutter test`

## Structure
- `lib/domain` – scoring and insights (the part worth showing judges)
- `lib/data` – local storage and sample data
- `lib/state` – app state
- `lib/screens`, `lib/widgets` – UI

## Demo limits
Data stays on the device. Sample data is made up.

## Ideas to build next
- Local notifications
- Family caregiver view
- Barcode scan
