# Security Policy

## Reporting a Vulnerability

If you discover a security vulnerability in this project, please report it responsibly.

**Do NOT open a public GitHub issue for security vulnerabilities.**

Instead, please email: **security@quran.com**

Include the following in your report:
- Description of the vulnerability
- Steps to reproduce
- Potential impact
- Suggested fix (if any)

We will acknowledge receipt within 48 hours and aim to provide a fix within 7 days for critical issues.

## Supported Versions

| Version | Supported          |
| ------- | ------------------ |
| master  | Yes                |

## Security Practices

- All secrets must be stored in environment variables, never committed to version control.
- Dependencies should be regularly audited with `bundle audit`.
- Pre-commit hooks are configured to detect accidentally committed secrets.
- SSL is enforced in production.
- Rate limiting is enabled via Rack::Attack.
- CORS is restricted to known frontend origins.
