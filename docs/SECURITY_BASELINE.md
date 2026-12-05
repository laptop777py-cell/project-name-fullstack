# Security and privacy baseline

This starter is not a secure production service. The API has no authentication and uses in-memory data. Keep it bound to localhost during development.

Before production:
- Use a vetted identity provider and passkeys / MFA where appropriate.
- Enforce authorization on every server-side resource; never trust client checks.
- Use TLS everywhere, secure headers, strict CORS allowlists and rate limits.
- Store passwords only through a proven password hashing scheme if managing credentials directly (Argon2id); never encrypt or log plaintext passwords.
- Use platform secure storage for tokens and a vetted encrypted database for sensitive local data.
- Encrypt backups and define key rotation and recovery procedures.
- Minimize collection; document retention; provide export and deletion workflows.
- Keep secrets out of source control; use a managed secret store.
- Add dependency scanning, SAST, DAST, fuzzing, audit logging and incident response.
- Do not send health, journal, or personal data to AI providers without explicit, informed opt-in.
- Review analytics and crash reporting for accidental personal-data capture.
- Commission independent penetration testing before launch.

No system can honestly promise that it is impossible to hack. Security is an ongoing engineering and operations process.
