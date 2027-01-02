# V-AI free-first delivery plan

## Stage 1 — Foundation
- Multilingual-ready web shell and API health endpoint.
- Capability catalogue for all 12 requested tools.
- Task intake only; no provider execution or paid calls.
- Approval and audit model to be added before external actions.

## Stage 2 — Agent core
- Authentication and per-user data isolation.
- Persistent task, approval, memory and audit records.
- Model adapter interface with explicit provider quotas and opt-in keys.
- Tests for authorization, language handling and task lifecycle.

## Stage 3 — First useful tools
Prioritize sourced research, document summary, meeting notes and diagram generation. Use local/open-source options where practical and expose resource requirements.

## Stage 4 — Media tools
Add speech, image, music, avatar and video integrations as separate adapters. Do not promise free unlimited generation; show quotas and provider pricing before activation.

## Stage 5 — Delivery
- Deploy web/API on free-tier services only after checking current limits.
- Configure a separate V-AI Supabase project only after selecting its organization and confirming any cost.
- Sign and verify Android APK builds.
- Configure an isolated subdomain only with explicit DNS approval; do not change the existing RaddSwap site.
