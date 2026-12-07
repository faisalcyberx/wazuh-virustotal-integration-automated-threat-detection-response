# Evidence and Screenshot Checklist

Use genuine screenshots captured from the completed lab. The repository intentionally does not contain fabricated evidence.

## Screenshot naming and placement

| # | Filename | Folder | Evidence objective |
|---:|---|---|---|
| 01 | `01-wazuh-manager-status.png` | `01-environment/` | Wazuh manager service is active |
| 02 | `02-wazuh-agent-status.png` | `01-environment/` | Kali Wazuh agent service is active |
| 03 | `03-virustotal-api-key-section.png` | `02-virustotal-api/` | VirusTotal API page is available; hide the complete key |
| 04 | `04-fim-directory-configuration.png` | `03-fim-configuration/` | FIM monitors `/var/tmp/FIM-Lab/` |
| 05 | `05-wazuh-custom-rules.png` | `04-detection-rules/` | Custom FIM rules 100310 and 100311 |
| 06 | `06-wazuh-rules-validation.png` | `04-detection-rules/` | Wazuh rules validation succeeds |
| 07 | `07-virustotal-integration-configuration.png` | `05-integration/` | Integration configured with a redacted API key |
| 08 | `08-wazuh-manager-running.png` | `05-integration/` | Manager is active after configuration |
| 09 | `09-virustotal-integration-log.png` | `05-integration/` | Integration activity or lookup result |
| 10 | `10-eicar-test-file-created.png` | `06-threat-detection/` | EICAR test file exists in the lab folder |
| 11 | `11-eicar-file-sha256.png` | `06-threat-detection/` | SHA-256 hash of the EICAR test file |
| 12 | `12-wazuh-fim-detection.png` | `06-threat-detection/` | Wazuh FIM event for the test file |
| 13 | `13-wazuh-virustotal-alert.png` | `06-threat-detection/` | VirusTotal positive-detection alert (rule 87105) |
| 14 | `14-virustotal-file-analysis.png` | `06-threat-detection/` | VirusTotal report for the EICAR hash |
| 15 | `15-active-response-script.png` | `07-active-response/` | Reviewed, path-restricted response script |
| 16 | `16-active-response-configuration.png` | `07-active-response/` | Active Response command and trigger configuration |
| 17 | `17-active-response-validation.png` | `07-active-response/` | Configuration/rule validation succeeds |
| 18 | `18-virustotal-positive-detection.png` | `07-active-response/` | Positive alert that triggers the response |
| 19 | `19-active-response-execution.png` | `07-active-response/` | Active Response success log |
| 20 | `20-malicious-file-removal-verification.png` | `07-active-response/` | EICAR file is absent after response |
| 21 | `21-wazuh-response-success-alert.png` | `07-active-response/` | Manager-side success alert (rule 100312), if configured |

## Before uploading

- Capture the real lab state; do not edit evidence to imply a result that did not occur.
- Hide the complete VirusTotal API key. A partially visible key is still a secret.
- Redact public IP addresses, private hostnames, account identifiers, access tokens, and unrelated personal information.
- Keep terminal output readable and include command or dashboard context where practical.
- Do not upload live malware, confidential files, or unrelated screenshots.
- If a step was not completed or an alert was not generated, leave that item pending instead of substituting another image.

## Completion status

This checklist describes expected evidence only. A filename or placeholder does not prove that a test passed. Mark a stage complete only after reviewing the genuine screenshot and, where appropriate, the underlying command output or Wazuh event.
