# Screenshot Evidence Index

Add genuine screenshots from your completed lab to the folders below. Keep the filenames exactly as listed so the README and SOP remain consistent.

| # | Filename | Folder | Evidence to capture |
|---:|---|---|---|
| 01 | `01-wazuh-manager-status.png` | `01-environment/` | Wazuh Manager service active |
| 02 | `02-wazuh-agent-status.png` | `01-environment/` | Kali Wazuh Agent active / manager agent list |
| 03 | `03-virustotal-api-key-section.png` | `02-virustotal-api/` | VirusTotal API key page with key completely hidden |
| 04 | `04-fim-directory-configuration.png` | `03-fim-configuration/` | FIM monitored directory configuration |
| 05 | `05-wazuh-custom-rules.png` | `04-detection-rules/` | Rules 100310 and 100311 |
| 06 | `06-wazuh-rules-validation.png` | `04-detection-rules/` | Successful analysisd configuration validation |
| 07 | `07-virustotal-integration-configuration.png` | `05-integration/` | Integration block with API key redacted |
| 08 | `08-wazuh-manager-running.png` | `05-integration/` | Manager active after integration setup |
| 09 | `09-virustotal-integration-log.png` | `05-integration/` | Relevant integration log evidence |
| 10 | `10-eicar-test-file-created.png` | `06-threat-detection/` | EICAR file present in isolated test directory |
| 11 | `11-eicar-file-sha256.png` | `06-threat-detection/` | EICAR SHA-256 output |
| 12 | `12-wazuh-fim-detection.png` | `06-threat-detection/` | FIM event / rule 100310 |
| 13 | `13-wazuh-virustotal-alert.png` | `06-threat-detection/` | VirusTotal positive detection |
| 14 | `14-virustotal-file-analysis.png` | `06-threat-detection/` | VirusTotal EICAR report |
| 15 | `15-active-response-script.png` | `07-active-response/` | Restricted response script |
| 16 | `16-active-response-configuration.png` | `07-active-response/` | Active Response command and target agent |
| 17 | `17-active-response-validation.png` | `07-active-response/` | Rule/config validation and service restart |
| 18 | `18-virustotal-positive-detection.png` | `07-active-response/` | Rule 87105 positive alert triggering response |
| 19 | `19-active-response-execution.png` | `07-active-response/` | Successful removal log line |
| 20 | `20-malicious-file-removal-verification.png` | `07-active-response/` | EICAR absent from monitored directory |
| 21 | `21-wazuh-response-success-alert.png` | `07-active-response/` | Rule 100312 success alert |

## Before uploading

- Redact the VirusTotal API key completely, including partial characters.
- Remove public IP addresses, personal usernames, account identifiers, and unrelated desktop content.
- Do not fabricate, edit, or combine evidence in a way that changes what the screenshot proves.
- Capture only the relevant terminal output or dashboard panel.
- If a test result was not observed, do not upload a screenshot implying that it succeeded.
