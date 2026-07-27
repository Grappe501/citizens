# Form Security and Spam Plan

**Project:** Citizens / Citizens United Arkansas Initiative
**Canonical root:** `H:\citizens`
**Document status:** Phase 0 planning — incomplete documentation set; research not claimed complete

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```

---

## Document status

Phase 0 planning for spam, abuse, and submission security controls across launch forms. No captcha vendor lock-in implemented; no handlers coded. Threat research ongoing elsewhere; completeness not claimed. Gate closed; implementation not authorized.

## Purpose

Protect intake integrity—reducing bots, spam pledges, malicious payloads, and duplicate floods—while preserving accessibility, avoiding harsh false accusations of legitimate users, and never weakening consent or privacy rules as a “security” excuse.

## Scope

- Layered defenses appropriate for public forms
- Accessibility constraints on friction
- Logging and admin signals without exposing PII publicly
- Relationship to deduplication and error UX
- Explicit non-goals (no public addresses as anti-spam theater)

## Out of scope

- Implementing WAFs, captcha accounts, or rate limiters in code now
- Full DDoS provider configuration (deployment/security docs later)
- Deferred CRM inbound message spam tools (not launch-authorized)
- Using government ID uploads as spam filters

## Dependencies

- `FORM_MASTER_SPECIFICATION.md` and per-form specs
- `../07-data/PERSON_IDENTITY_AND_DEDUPLICATION.md`
- `../05-user-experience/ERROR_AND_CONFIRMATION_EXPERIENCE.md`
- `../11-security-privacy/THREAT_MODEL.md` (planned)
- `../10-technical-architecture/` error handling (planned)

## Decisions already made

- Launch forms need spam protection planning before implementation (honeypot and/or accessible challenge, rate limits, server-side validation, payload size limits).
- Security controls must not preselect consent or hide consent.
- Server-side validation is mandatory planning; client checks are convenience only.
- Malicious content (script injection in text fields) must be neutralized at storage/display boundaries in later implementation.
- Duplicate floods use soft duplicate warnings + rate limits rather than publishing who already signed.
- Admin can see spam scores/flags; public users get calm friction messages.
- Leadership and town-hall host submissions require human review regardless of spam score.
- Deferred automated communications must not be triggered directly from raw untrusted submissions without review rules when those products are later authorized (they remain not launch-authorized).

## Open questions

- Captcha/challenge vendor vs first-party proof-of-work vs Turnstile-like options—ADR later.
- Exact rate limit thresholds per IP/email.
- Whether to auto-quarantine submissions below a score versus accept-with-flag.

## Required outputs

### Defense layers

| Layer | Planning control |
|---|---|
| Network/edge | Rate limiting, bot scoring (provider selection via later ADR) |
| Form UX | Honeypot field hidden accessibly from real users; time-to-submit heuristics |
| Challenge | Accessible alternative if interactive challenge used; no pure vision-only CAPTCHA without alternative |
| Validation | Schema validation; length limits; email checks |
| Content | Strip/escape dangerous HTML; constrain URLs in notes if needed |
| Identity | Dedup warnings; velocity checks per email |
| Review | Admin flags; quarantine queue option |
| Privacy | No public posting of submissions as anti-spam “transparency” |

### Accessibility rules for friction

- Challenges must have non-visual paths or avoid exclusive visual puzzles.
- Rate-limit messages explain wait time calmly.
- Do not invalidate submissions solely because optional consents were left unchecked.

### Payload and abuse examples to plan for

- Script tags in notes/motivation fields
- Disposable email floods (signal, not always block)
- Fake leadership applications
- Venue address spam (still store privately if accepted—never publish)

### Admin signals

- `spam_score`, `quarantine_status`, `rate_limited_count` conceptual fields
- Duplicate warning integration
- Export exclusions for quarantined rows by default

### Incident posture (planning)

If spam overwhelms intake: tighten limits; enable challenge; preserve accepted good data; communicate honesty on public forms if temporarily paused—do not silently drop without admin visibility.

## Acceptance criteria

- Layered plan documented; accessibility constraints stated; consent not abused as security; no public address publication; human review for sensitive forms; deferred CRM excluded.
- Gate closed; not implemented.

## Documentation-gate impact

Supports security, forms, and accessibility audits. Final vendor ADRs still required before implementation. Gate remains CLOSED.

## Related documents

- `FORM_MASTER_SPECIFICATION.md`
- `../07-data/PERSON_IDENTITY_AND_DEDUPLICATION.md`
- `../11-security-privacy/README.md`
- `../05-user-experience/ERROR_AND_CONFIRMATION_EXPERIENCE.md`
- `CONSENT_LANGUAGE_PLAN.md`

### Planning notes — legal accuracy risks

Do not auto-publish user-entered “legal claims” from free-text notes onto educational pages.

### Planning notes — privacy

Spam logs can contain PII—protect like intake data; never public.

### Planning notes — accessibility

Friction that blocks assistive tech is a launch defect risk.

### Planning notes — future compatibility

Quarantine flags should transfer into later CRM carefully without auto-messaging quarantined rows.

### Planning notes — public trust

Calm security UX beats accusing Arkansans of being bots when uncertain.

---

```text
DOCUMENTATION GATE: CLOSED
APPLICATION IMPLEMENTATION: NOT AUTHORIZED
```
