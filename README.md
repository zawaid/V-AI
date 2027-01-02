# V-AI

V-AI is an independent, free-tier-first, multilingual and proactive AI agent platform. It is separate from RaddSwap and StockSwap, with its own repository, backend, credentials, database and deployment.

## Language support

- Multilingual interface and user-selectable language.
- Automatic language detection for chat and content.
- Respond in the user's language and support mixed-language conversations.
- Translation fallback when a selected model does not handle a language well.
- Keep language/provider limitations visible; no provider can guarantee equal quality in every language.

## Product capabilities

1. Document summaries and audio
2. Infographics and diagrams
3. Presentations and web pages
4. Website and app building
5. Music and songs
6. Voiceovers
7. Avatar videos
8. Meeting notes
9. Logos and brand design
10. AI video and animation
11. Research with sources
12. Photo editing

## Agent foundation

- Chat, task planning and execution
- Long-term memory with user controls
- Proactive monitoring and scheduled workflows
- Approval center for consequential actions
- Task history and auditable activity log
- Modular provider adapters for language, speech, image, video and research

## Free-first and safety principles

Prefer open-source components and free tiers. Clearly show quotas, rate limits and paid-provider requirements. Do not promise unlimited AI or media generation. Paid services must be opt-in. Require explicit approval before external, sensitive, paid or irreversible actions.

## Initial architecture

- `apps/api`: FastAPI backend and capability registry
- `apps/web`: Next.js dashboard
- `apps/mobile`: Flutter Android client
- `supabase/migrations`: database schema and row-level security
- `docs`: architecture and delivery roadmap

## Development status

The repository is initialized. Production deployment, provider integrations, security review, and signed Android APK builds remain to be implemented and verified.
