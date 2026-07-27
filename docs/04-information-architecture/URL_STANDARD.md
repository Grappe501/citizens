```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

# URL Standard

## Document status

Phase 0 planning — in_progress; research/content not complete; gate CLOSED.

This standard plans public URL conventions for the provisional route tree. It does not authorize implementing routes or redirects in application code.

## Purpose

Keep URLs human-readable, stable, and honest so educational resources and citations can be shared without leaking unstable internal IDs—and so legal-limits and process pages remain bookmarkable as the IA moves from provisional to Phase 3 confirmation.

## Scope

- Slug conventions, case, separators, and nesting.
- Canonical URL planning rules.
- Redirect policy planning for future renames.
- Prohibitions (date-based URLs unless required; unstable IDs).
- Metadata planning hooks (titles/descriptions as content fields, not code).

## Out of scope

- DNS, HTTPS certificates, or Netlify domain configuration steps beyond noting future deployment docs.
- Implementing trailing-slash middleware.
- Short-link services.

## Dependencies

- `PROVISIONAL_SITE_MAP.md` (PROVISIONAL until Phase 3).
- `NAVIGATION_MODEL.md`, `RELATED_CONTENT_MODEL.md`.
- `MASTER_BUILD_PLAN.md` §10.4.
- Deployment docs later under `docs/14-deployment/`.

## Decisions already made

- Use lowercase kebab-case segments: `/arkansas-options/legal-limits`.
- Nest by topic cluster as in the provisional tree; do not flatten in a way that obscures hierarchy without Phase 3 decision.
- Public URLs must not include database IDs, session tokens, or editor revision numbers.
- Avoid date-dependent path segments unless an official document identity requires a date and the content team documents why.
- County pages: `/counties/[county-slug]` with deterministic slugs from official county names (normalization rules during data planning).
- Canonical host and HTTPS details follow later deployment architecture; planning assumes a single canonical public host when launched.
- Renames after publication (future) require redirect entries; while provisional, prefer stable slugs now to reduce later churn.
- Query parameters may be used later for non-content state (e.g., form confirmation flags) but must not be required to access core educational content.

### Legal accuracy risks

Clever marketing slugs like `/overturn-citizens-united` that encode false claims; such slugs are forbidden even if the page body is accurate.

### Privacy implications

URLs must not embed personal data (names, emails, phones) in paths or query strings for shareable educational links.

### Accessibility implications

Readable slugs improve link purpose when URLs are announced or displayed as text.

### Future compatibility implications

Stable slugs protect citations and external backlinks when the stack changes after gate authorization.

### Public trust implications

Honest slugs (`legal-limits`) beat sensational false slugs.

## Open questions

- Trailing slash policy (pick one in Phase 3/tech architecture and stick to it).
- Whether `/states/lessons-for-arkansas` remains nested under `/states` after Phase 3.
- Default county slug list source file location under data docs.

## Required outputs

- Slug and nesting rules.
- Forbidden slug patterns including hard-boundary violations.
- Redirect and canonical planning notes.

## Acceptance criteria

- Aligns with provisional tree naming.
- Forbids nullification marketing slugs.
- Gate CLOSED; no implementation authorization; map remains provisional until Phase 3.

## Documentation-gate impact

URL standards support a complete, auditable route map. Do not open the gate. Gate remains CLOSED.

## Related documents

- `docs/04-information-architecture/PROVISIONAL_SITE_MAP.md`
- `docs/04-information-architecture/NAVIGATION_MODEL.md`
- `docs/14-deployment/README.md`
- `docs/10-technical-architecture/README.md`

---

## Forbidden slug patterns (examples of what not to create)

- `/overturn-citizens-united`
- `/nullify-scotus`
- `/arkansas-strikes-down-citizens-united`
- Any path that asserts state statute or state constitutional amendment alone reverses the U.S. Supreme Court decision

Prefer accurate paths such as `/arkansas-options/legal-limits`, `/arkansas-options/legislative-path`, `/arkansas-options/federal-amendment-path`.

## Canonical and redirect planning notes

1. Choose one canonical form per resource when implementation is authorized.
2. Maintain a redirect registry document when renames occur after Phase 3 finalization.
3. Preserve `/arkansas-options/legal-limits` as a durable teaching URL even if surrounding labels change.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
