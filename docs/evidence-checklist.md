# Evidence and Screenshot Checklist

## Evidence status

The repository currently contains 20 uploaded screenshot files, including three alternate captures. Files are organized under `screenshots/` by implementation phase.

| # | Evidence | Repository file | Status |
|---:|---|---|---|
| 01 | Wazuh manager service status | `screenshots/01-environment/01-wazuh-manager-status.PNG` | Uploaded |
| 02 | Kali Wazuh agent status | `screenshots/01-environment/02-wazuh-agent-status.PNG` | Uploaded |
| 03 | VirusTotal API key page | `screenshots/02-virustotal-api/03-virustotal-api-key-section.PNG` | Uploaded — secret visibility must be reviewed |
| 04 | FIM directory configuration | `screenshots/03-fim-configuration/04-fim-directory-configuration.PNG` | Uploaded |
| 05 | Custom FIM rules 100310 and 100311 | `screenshots/04-detection-rules/05-wazuh-custom-rules.PNG` | Uploaded |
| 06 | Wazuh rules validation | `screenshots/04-detection-rules/06-wazuh-rules-validation.PNG` | Uploaded |
| 07 | VirusTotal integration configuration | `screenshots/05-integration/07-virustotal-integration-configuration.PNG` | Uploaded — secret visibility must be reviewed |
| 08 | Wazuh manager running | `screenshots/05-integration/08-wazuh-manager-running.PNG` | Uploaded |
| 09 | VirusTotal integration log | `screenshots/05-integration/09-virustotal-integration-log.PNG` | Uploaded |
| 10 | EICAR test file created | `screenshots/06-threat-detection/10-eicar-test-file-created.PNG` | Uploaded |
| 11 | EICAR SHA-256 | `screenshots/06-threat-detection/11-eicar-file-sha256.PNG` | Uploaded |
| 12 | Wazuh FIM detection | `screenshots/06-threat-detection/12-wazuh-fim-detection.PNG` | Uploaded; alternate retained |
| 13 | VirusTotal positive alert | `screenshots/06-threat-detection/13-wazuh-virustotal-alert.PNG` | Uploaded; alternate retained |
| 14 | VirusTotal file analysis | `screenshots/06-threat-detection/14-virustotal-file-analysis.PNG` | Uploaded |
| 15 | Restricted Active Response script | `screenshots/07-active-response/15-active-response-script.PNG` | Uploaded |
| 16 | Active Response configuration | `screenshots/07-active-response/16-active-response-configuration.PNG` | Uploaded |
| 17 | Active Response validation | `screenshots/07-active-response/17-active-response-validation.PNG` | Uploaded; alternate retained |
| 18 | VirusTotal positive detection | `screenshots/07-active-response/18-virustotal-positive-detection.PNG` | Uploaded |
| 19 | Active Response execution | `screenshots/07-active-response/19-active-response-execution.PNG` | Uploaded |
| 20 | Post-response file-removal verification | `screenshots/07-active-response/20-malicious-file-removal-verification.PNG` | **Missing** |
| 21 | Wazuh response success alert (rule 100312) | `screenshots/07-active-response/21-wazuh-response-success-alert.PNG` | Uploaded |

## Remaining work

1. Add screenshot 20 showing a post-response check that confirms the EICAR file is absent from `/var/tmp/FIM-Lab/`.
2. Review screenshots 03 and 07 to ensure no part of the VirusTotal API key is visible. If a key was exposed publicly, revoke it and generate a replacement.
3. Review all captures for public IP addresses, account identifiers, personal usernames, tokens, and unrelated personal information before sharing the repository publicly.

## Evidence integrity

- Keep genuine, unaltered lab captures. Alternate captures are preserved rather than discarded.
- Do not upload live malware, confidential files, or real API credentials.
- A screenshot filename does not prove a configuration is correct or that a test succeeded.
- Do not mark missing evidence as complete or claim that automated removal was verified without the corresponding post-response check.
