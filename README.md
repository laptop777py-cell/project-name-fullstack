# Project Name — Full-stack cross-platform application scaffold

Version: 0.2.0 · Product name intentionally undecided.

This package expands the initial Flutter MVP into a full-stack development foundation. It includes:
- Flutter client (Android/iOS/Windows/Linux) with dashboard, habits, focus timer and tasks.
- Flutter routing/state/API integration foundation using Riverpod, GoRouter and Dio (integration files are supplied separately from the current MVP UI).
- FastAPI backend with versioned REST endpoints, SQLAlchemy 2, PostgreSQL, Alembic, JWT access tokens, password hashing, RBAC primitives, request IDs, baseline security headers, and validation.
- Redis + Celery background-job foundation.
- Local object-storage adapter interface, email/push/payment provider interfaces.
- Docker Compose development stack, environment template, GitHub CI workflows.
- Architecture, UI/UX specification, privacy/security plan, test and release checklists.
- 120-feature product roadmap.

## Critical status statement
This is a substantial **development scaffold**, not a finished or independently audited production system. External providers still require account credentials and configuration. The sample auth system needs a security review before real users. Payment, email, push, object storage and AI integrations are provider adapters/interfaces, not active paid integrations. No APK has been compiled or device-tested in this environment. No software can guarantee 100% security or zero bugs.

## Quick start (backend)
1. Copy `.env.example` to `.env` and replace every development secret before use.
2. Start services: `docker compose up --build -d`
3. Apply schema: `docker compose exec api alembic upgrade head`
4. API docs: `http://localhost:8000/docs`
5. Health: `http://localhost:8000/health`

The Compose stack is for local development only. Do not expose it publicly.

## Run Flutter
Install Flutter stable and the Android SDK / relevant desktop toolchains:
```bash
cd client
flutter pub get
flutter run
```
The MVP interface remains runnable as supplied. The new `lib/core/` integration foundation is ready for the next UI migration; the existing screen state is still local/in-memory and does not yet call the API.
Android APK:
```bash
flutter build apk --release
```
Output: `client/build/app/outputs/flutter-apk/app-release.apk`

iOS builds require macOS + Xcode. Windows/Linux require their desktop toolchains.

## Android + Termux
Use Termux for unzip/edit/git. For reliable Flutter Android builds, use a PC or GitHub Actions cloud runner. Push to a private GitHub repository; the included workflow builds and uploads an APK artifact. Download that artifact to the Android phone and install it after enabling installation from that trusted source.

## Backend tests
```bash
cd server
python -m venv .venv
# activate venv, then:
pip install -r requirements.txt
pytest
```
For local tests without PostgreSQL, set `DATABASE_URL=sqlite:///./test.db` and `REDIS_URL=redis://localhost:6379/0`. The app's production database target is PostgreSQL.

## Production readiness gates
- Replace all secrets; configure TLS, trusted hosts, strict CORS, secure cookies/token policy and production rate limiting.
- Use a managed identity provider or complete external security review of authentication, refresh-token rotation, revocation, MFA/passkeys, recovery and abuse controls.
- Configure private object storage, malware scanning for uploads, lifecycle policies and signed URLs.
- Configure verified email sender, push provider, payment provider and webhook signature validation.
- Configure backups, restore drills, database migrations, monitoring, alerting, incident response and privacy retention.
- Complete threat model, SAST/DAST, dependency scanning, E2E tests, accessibility review and independent penetration test.
