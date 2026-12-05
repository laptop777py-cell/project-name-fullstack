# Integration inventory

| Integration | Current state | Required to activate |
|---|---|---|
| Payment gateway | Provider protocol only | Select provider, merchant account, signed webhook handling, test mode |
| Email | Provider protocol only | SMTP/API vendor, verified sender, templates, bounce handling |
| Push | Provider protocol only | FCM/APNs credentials, permission UX, token lifecycle |
| Analytics | Not wired | Privacy review, consent, event taxonomy, SDK |
| Error monitoring | Sentry DSN setting only | SDK, scrub sensitive data, alert routing |
| Media storage | Protocol + local mount | Private object store, signed URLs, scanning |
| AI | Roadmap/provider-neutral plan | Provider choice, consent, data minimization, safety evaluation |
