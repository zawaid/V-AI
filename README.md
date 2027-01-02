# V-AI

V-AI is an independent, free-tier-first, multilingual and proactive AI agent platform. It is separate from RaddSwap and StockSwap, with its own repository, backend, credentials, database and deployment.

## Current foundation
- Web dashboard shell: `apps/web`
- FastAPI API with health, capability catalogue and task-intake endpoints: `apps/api`
- Flutter Android shell: `apps/mobile`
- Dedicated-project database migration with row-level security: `supabase/migrations`
- Free-first staged delivery plan: `docs/FREE_FIRST_PLAN.md`

## 12 planned capabilities
Document summary and audio; infographics and diagrams; presentations and web pages; website and app building; music and songs; voiceovers; avatar videos; meeting notes; logo and brand design; AI video and animation; research with sources; photo editing.

## Language approach
The foundation detects the browser language and has a language selector. Full language coverage requires the selected AI/translation provider to support the language. Equal quality in every language cannot be guaranteed. Provider adapters, translation fallback and broader UI translations are future implementation work.

## Run locally
API:
```bash
cd apps/api
python -m venv .venv
. .venv/bin/activate
pip install -r requirements.txt
uvicorn app.main:app --reload
```

Web (Node.js 20+):
```bash
cd apps/web
npm install
npm run dev
```

Flutter (Flutter SDK installed):
```bash
cd apps/mobile
flutter pub get
flutter run
```

The web app expects the API at `http://localhost:8000` by default. Set `NEXT_PUBLIC_VAI_API_URL` to override it.

## Important status
This is an initial scaffold, not a production-ready service. Authentication, persistent task execution, model integrations, proactive scheduling, complete translations, security testing, deployment and signed APK delivery are not complete. No paid provider is configured or called.
