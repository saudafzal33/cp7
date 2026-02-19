# PakPool (Free-first MVP) — Flutter + Node/TS + WebSockets + OpenStreetMap

This repo is a **free-first** implementation scaffold for a Pakistan-first carpool app:
- Flutter app (Rider/Driver toggle)
- Node.js/TypeScript backend (Express) + **WebSockets** for chat + live tracking
- **OpenStreetMap** maps via `flutter_map` (no API keys)
- Matching/search endpoints (basic, extendable)
- Safety center (SOS stub, trip share token)
- Admin endpoints (basic metrics/stubs)
- Codemagic CI workflow for Android builds via GitHub

## What is truly "free"
- Code: free
- Maps: OpenStreetMap tiles (subject to fair use; for scale, self-host tiles)
- Real-time: WebSockets (you host the server)

## What cannot be permanently free at scale
- SMS OTP, payment gateways, heavy map/routing, large-scale hosting.
This MVP uses **email+password** auth to avoid paid SMS.

## Quick start
### Backend
```bash
cd backend
npm i
npm run dev
```

### Flutter
```bash
cd app
flutter pub get
flutter run
```

Backend default:
- HTTP API: http://localhost:8080/api/v1
- WebSocket: ws://localhost:8080/ws

For Android emulator, set base URL to `http://10.0.2.2:8080`.

## Codemagic
`codemagic.yaml` builds APK + AAB. Provide signing configs in Codemagic UI.
