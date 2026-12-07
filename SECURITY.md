# Security Policy

## Scope

This repository is an educational Wazuh and VirusTotal lab. Its examples are intended for isolated, authorized testing with the EICAR anti-malware test file.

## Secrets and sensitive information

- Never commit a real VirusTotal API key, access token, password, private key, or production credential.
- Keep API keys in the protected Wazuh manager configuration and restrict file permissions.
- Redact API keys, public IP addresses, private hostnames, usernames, and account identifiers from screenshots and logs.
- Do not upload confidential files to public scanning services without explicit authorization.

## Active Response safety

The example response script deletes a file. It is intentionally restricted to direct child files in `/var/tmp/FIM-Lab/` and rejects symlink targets. Do not broaden this path restriction or deploy the example to production without a separate security review, testing, approval, and recovery plan.

Use only the harmless EICAR test file in an isolated lab. Never test this workflow with live malware or valuable data.

## Reporting

If you identify a security issue in this repository, do not publish API keys, personal data, or exploit details in a public issue. Contact the repository maintainer privately through an available GitHub contact channel and provide a concise description and safe reproduction steps.
