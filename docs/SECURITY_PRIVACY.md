# Security and privacy plan

## Implemented in scaffold
- Argon2 password hashing via Passlib.
- Short-lived signed access JWTs.
- Authenticated habit endpoints with owner-scoped queries.
- Pydantic input constraints.
- CORS allowlist configuration, production trusted-host middleware, request IDs and baseline response headers.
- Non-root container user and environment-based configuration.

## Not yet implemented / production gaps
- Refresh token rotation/revocation, MFA/passkeys, email verification, password reset and login abuse protection.
- Per-route distributed rate limiting (dependency is included but policy not wired).
- Production-grade secrets manager, key rotation and managed TLS termination.
- Encryption at rest/key management for database, object storage and local client data.
- Malware scanning, signed upload/download URLs and storage lifecycle rules.
- RBAC administration, moderator/admin audit trail and support-access workflow.
- Consent management, privacy retention/deletion workflows and data export.
- Independent threat model, SAST/DAST, penetration test and incident response.

Do not expose this scaffold to the public internet. Set a random secret, use TLS, configure a managed database and review every security control before production.
