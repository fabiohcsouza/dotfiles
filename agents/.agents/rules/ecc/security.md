# Security

## Before a commit

Each one the code has a surface for (a script has no CSRF, a CLI no rate limit):

- No hardcoded secrets (API keys, passwords, tokens); use env vars or a secret manager.
- User input validated.
- Queries parameterized. HTML sanitized. CSRF protection on.
- Authentication and authorization verified.
- Rate limiting on endpoints.
- Error messages leak nothing sensitive.
- Validate required secrets at startup; rotate anything exposed.

## On a finding

Stop → `security` agent → fix CRITICAL before going on → rotate exposed
secrets → look for the same issue elsewhere in the codebase.
