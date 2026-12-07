# Screenshot Evidence Index

Genuine lab screenshots are grouped by implementation phase. The three files marked **alternate** are retained as additional captures of the same evidence item.

| Evidence | File |
|---|---|
| Wazuh manager status | [01-wazuh-manager-status.PNG](01-environment/01-wazuh-manager-status.PNG) |
| Wazuh agent status | [02-wazuh-agent-status.PNG](01-environment/02-wazuh-agent-status.PNG) |
| VirusTotal API key page | [03-virustotal-api-key-section.PNG](02-virustotal-api/03-virustotal-api-key-section.PNG) |
| FIM directory configuration | [04-fim-directory-configuration.PNG](03-fim-configuration/04-fim-directory-configuration.PNG) |
| Custom Wazuh rules | [05-wazuh-custom-rules.PNG](04-detection-rules/05-wazuh-custom-rules.PNG) |
| Rules validation | [06-wazuh-rules-validation.PNG](04-detection-rules/06-wazuh-rules-validation.PNG) |
| VirusTotal integration configuration | [07-virustotal-integration-configuration.PNG](05-integration/07-virustotal-integration-configuration.PNG) |
| Wazuh manager running | [08-wazuh-manager-running.PNG](05-integration/08-wazuh-manager-running.PNG) |
| VirusTotal integration log | [09-virustotal-integration-log.PNG](05-integration/09-virustotal-integration-log.PNG) |
| EICAR test file created | [10-eicar-test-file-created.PNG](06-threat-detection/10-eicar-test-file-created.PNG) |
| EICAR SHA-256 | [11-eicar-file-sha256.PNG](06-threat-detection/11-eicar-file-sha256.PNG) |
| Wazuh FIM detection | [12-wazuh-fim-detection.PNG](06-threat-detection/12-wazuh-fim-detection.PNG) |
| Alternate FIM capture | [12-wazuh-fim-detection-alternate.PNG](06-threat-detection/12-wazuh-fim-detection-alternate.PNG) |
| VirusTotal alert | [13-wazuh-virustotal-alert.PNG](06-threat-detection/13-wazuh-virustotal-alert.PNG) |
| Alternate VirusTotal alert capture | [13-wazuh-virustotal-alert-alternate.PNG](06-threat-detection/13-wazuh-virustotal-alert-alternate.PNG) |
| VirusTotal file analysis | [14-virustotal-file-analysis.PNG](06-threat-detection/14-virustotal-file-analysis.PNG) |
| Active Response script | [15-active-response-script.PNG](07-active-response/15-active-response-script.PNG) |
| Active Response configuration | [16-active-response-configuration.PNG](07-active-response/16-active-response-configuration.PNG) |
| Active Response validation | [17-active-response-validation.PNG](07-active-response/17-active-response-validation.PNG) |
| Alternate validation capture | [17-active-response-validation-alternate.PNG](07-active-response/17-active-response-validation-alternate.PNG) |
| Positive VirusTotal detection | [18-virustotal-positive-detection.PNG](07-active-response/18-virustotal-positive-detection.PNG) |
| Active Response execution | [19-active-response-execution.PNG](07-active-response/19-active-response-execution.PNG) |
| Wazuh response success alert | [21-wazuh-response-success-alert.PNG](07-active-response/21-wazuh-response-success-alert.PNG) |

## Intentionally not included

- **20-malicious-file-removal-verification.PNG** — intentionally omitted at the project owner's request. This optional post-response verification capture is not included in the published evidence set.

## Security and evidence handling

- The project owner confirms that the VirusTotal API key is hidden in screenshots 03 and 07.
- Redact public IP addresses, personal usernames, account identifiers, tokens, and unrelated desktop content.
- Do not upload live malware or confidential files.
- Keep original captures. Alternate captures are retained rather than silently discarded.
- A filename or screenshot alone does not prove the underlying configuration is safe; review the visible contents before public release.
