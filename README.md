# VirusTotal Integration with Wazuh SIEM
### Automated Threat Detection and Response

**Author:** Faisal CyberX  
**Project type:** Blue Team | SIEM | Threat Intelligence | Malware Detection  
**Platform:** Wazuh SIEM 4.14.x, Ubuntu Server 24.04, Kali Linux Wazuh Agent, VirusTotal Community API

[![Platform](https://img.shields.io/badge/SIEM-Wazuh-blue)](https://wazuh.com/) [![Threat Intelligence](https://img.shields.io/badge/Threat%20Intelligence-VirusTotal-394EFF)](https://www.virustotal.com/) [![Lab](https://img.shields.io/badge/Lab-EICAR%20Test%20Sample-orange)](https://www.eicar.org/) [![Validation](https://github.com/faisalcyberx/wazuh-virustotal-integration-automated-threat-detection-response/actions/workflows/validate.yml/badge.svg)](https://github.com/faisalcyberx/wazuh-virustotal-integration-automated-threat-detection-response/actions/workflows/validate.yml)

## Overview

This project integrates Wazuh File Integrity Monitoring (FIM) with VirusTotal threat intelligence to investigate file hashes, identify known malicious files, generate security alerts, and demonstrate a tightly scoped Active Response workflow.

A Linux endpoint monitors a dedicated lab directory. When a file is created or modified, Wazuh generates a FIM event. The Wazuh VirusTotal integration uses the file hash to request reputation information. A positive VirusTotal result can trigger a custom response that removes a test file only when its path is inside the designated lab directory.

> **Safety:** Automated deletion is destructive. The example response script is restricted to `/var/tmp/FIM-Lab/`. Test only in an isolated, authorized lab and use the harmless EICAR anti-malware test file. Review and adapt the script before enabling it in any environment.

## Detection and response workflow

```text
Linux endpoint file activity
          |
          v
Wazuh File Integrity Monitoring
          |
          v
Custom FIM rules (100310 / 100311)
          |
          v
Wazuh VirusTotal integration
          |
          v
VirusTotal hash reputation lookup
          |
          v
Positive detection (standard rule 87105)
          |
          v
Restricted Wazuh Active Response
          |
          v
Removal result logged and verified
          |
          v
Custom response alert (100312 / 100313)
```

## Lab environment

| Component | Configuration |
|---|---|
| SIEM | Wazuh 4.14.x |
| Manager | Ubuntu Server 24.04 on AWS EC2 |
| Endpoint | Kali Linux with Wazuh Agent |
| File monitoring | Wazuh FIM / Syscheck |
| Threat intelligence | VirusTotal Community API |
| Test artifact | EICAR anti-malware test file |
| Monitored directory | `/var/tmp/FIM-Lab/` |
| Response | Wazuh Active Response with a path-restricted shell script |

Use your own manager address, agent name, and environment-specific values. Do not publish private IP addresses, credentials, API keys, or sensitive screenshots.

## Repository structure

```text
.
├── README.md
├── LICENSE
├── SECURITY.md
├── .gitignore
├── .github/
│   └── workflows/
│       └── validate.yml
├── docs/
│   ├── SOP.md
│   ├── architecture.md
│   └── detection-response.md
├── configurations/
│   ├── ossec.conf.example
│   ├── local_rules.xml
│   └── remove-threat.sh
└── screenshots/
    ├── README.md
    ├── 01-environment/
    ├── 02-virustotal-api/
    ├── 03-fim-configuration/
    ├── 04-detection-rules/
    ├── 05-integration/
    ├── 06-threat-detection/
    └── 07-active-response/
```

## Implementation guide

1. Verify the Wazuh manager and connected Linux agent.
2. Create a VirusTotal Community account and obtain an API key.
3. Configure FIM to monitor `/var/tmp/FIM-Lab/`.
4. Add and validate custom FIM rules 100310 and 100311.
5. Configure the Wazuh VirusTotal integration using a protected API key.
6. Create the EICAR test sample and record its hash.
7. Verify FIM events, VirusTotal reputation, and the positive detection alert.
8. Configure the restricted Active Response script and response rules.
9. Validate detection, response execution, file removal, and the resulting alert.

The full step-by-step procedure is in **[docs/SOP.md](docs/SOP.md)**. Review the [architecture](docs/architecture.md), [detection and response notes](docs/detection-response.md), and [screenshot evidence checklist](docs/evidence-checklist.md) before adapting the lab.

## Custom rule reference

| Rule ID | Purpose |
|---|---|
| 100310 | New file in the monitored lab directory |
| 100311 | Modified file in the monitored lab directory |
| 87105 | Standard Wazuh VirusTotal positive-detection rule (verify against installed ruleset) |
| 100312 | Successful threat-removal log event |
| 100313 | Failed threat-removal log event |

Rule IDs 100310–100313 are lab-specific examples. Confirm they are unused before adding them to another Wazuh deployment. Rule 87105 is referenced by the documented VirusTotal integration workflow; verify its presence in the installed Wazuh ruleset.

## Evidence and screenshots

The following evidence previews are embedded directly from this repository. Select an image to view the full-size capture.

### Environment and configuration

| Wazuh manager status | Wazuh agent status |
|---|---|
| ![Wazuh manager status](screenshots/01-environment/01-wazuh-manager-status.PNG) | ![Wazuh agent status](screenshots/01-environment/02-wazuh-agent-status.PNG) |

| VirusTotal API configuration | FIM directory configuration |
|---|---|
| ![VirusTotal API configuration](screenshots/02-virustotal-api/03-virustotal-api-key-section.PNG) | ![FIM directory configuration](screenshots/03-fim-configuration/04-fim-directory-configuration.PNG) |

| Custom Wazuh rules | Rules validation |
|---|---|
| ![Custom Wazuh rules](screenshots/04-detection-rules/05-wazuh-custom-rules.PNG) | ![Rules validation](screenshots/04-detection-rules/06-wazuh-rules-validation.PNG) |

### VirusTotal integration and threat detection

| Integration configuration | Wazuh manager running |
|---|---|
| ![VirusTotal integration configuration](screenshots/05-integration/07-virustotal-integration-configuration.PNG) | ![Wazuh manager running](screenshots/05-integration/08-wazuh-manager-running.PNG) |

| Integration log | EICAR test file |
|---|---|
| ![VirusTotal integration log](screenshots/05-integration/09-virustotal-integration-log.PNG) | ![EICAR test file created](screenshots/06-threat-detection/10-eicar-test-file-created.PNG) |

| EICAR SHA-256 | Wazuh FIM detection |
|---|---|
| ![EICAR SHA-256](screenshots/06-threat-detection/11-eicar-file-sha256.PNG) | ![Wazuh FIM detection](screenshots/06-threat-detection/12-wazuh-fim-detection.PNG) |

| VirusTotal alert | VirusTotal file analysis |
|---|---|
| ![Wazuh VirusTotal alert](screenshots/06-threat-detection/13-wazuh-virustotal-alert.PNG) | ![VirusTotal file analysis](screenshots/06-threat-detection/14-virustotal-file-analysis.PNG) |

### Active Response

| Active Response script | Active Response configuration |
|---|---|
| ![Active Response script](screenshots/07-active-response/15-active-response-script.PNG) | ![Active Response configuration](screenshots/07-active-response/16-active-response-configuration.PNG) |

| Active Response validation | Positive VirusTotal detection |
|---|---|
| ![Active Response validation](screenshots/07-active-response/17-active-response-validation.PNG) | ![Positive VirusTotal detection](screenshots/07-active-response/18-virustotal-positive-detection.PNG) |

| Active Response execution | Wazuh response success alert |
|---|---|
| ![Active Response execution](screenshots/07-active-response/19-active-response-execution.PNG) | ![Wazuh response success alert](screenshots/07-active-response/21-wazuh-response-success-alert.PNG) |

See the complete [screenshot evidence index](screenshots/README.md) for alternate captures and filenames. The post-response file-removal verification capture (Screenshot 20) is intentionally omitted at the project owner's request.


Add your genuine lab screenshots to the matching folders. Use the numbered filenames in the [screenshot evidence index](screenshots/README.md) and the detailed [evidence checklist](docs/evidence-checklist.md). Redact API keys, public IPs, usernames, tokens, and unrelated personal information before uploading.

The uploaded captures are organized by lab phase in the [screenshot evidence index](screenshots/README.md). The post-response file-removal verification capture is intentionally omitted at the project owner's request; see the [evidence checklist](docs/evidence-checklist.md).

## Security considerations

Read the repository [Security Policy](SECURITY.md) before running or adapting the Active Response example.

- Never commit a real VirusTotal API key. Use the placeholder `YOUR_VIRUSTOTAL_API_KEY` in examples.
- Do not expose API keys in terminal screenshots, dashboard captures, logs, or articles.
- VirusTotal Community API usage is rate-limited and subject to VirusTotal's terms. Check the current limits and permitted-use policy before running automated lookups.
- A hash with no VirusTotal result is **unknown**, not proven safe.
- EICAR is a harmless antivirus test artifact, not live malware.
- Keep automated file removal disabled until the script, path restrictions, command registration, and target agent have been reviewed and tested.
- Do not deploy this lab's deletion workflow to production endpoints without a formal change, safety, and rollback review.

## References

- [Wazuh documentation](https://documentation.wazuh.com/current/)
- [Wazuh – VirusTotal integration](https://documentation.wazuh.com/current/user-manual/capabilities/malware-detection/virus-total-integration.html)
- [Wazuh – Detecting and removing malware using VirusTotal](https://documentation.wazuh.com/current/proof-of-concept-guide/detect-remove-malware-virustotal.html)
- [VirusTotal](https://www.virustotal.com/)
- [VirusTotal API documentation](https://docs.virustotal.com/reference/overview)
- [EICAR anti-malware test file](https://www.eicar.org/download-anti-malware-testfile/)

## Related article

[VirusTotal Integration with Wazuh SIEM – Automated Threat Detection and Response](https://medium.com/@faisalcyberx/virustotal-integration-with-wazuh-siem-automated-threat-detection-and-response-a9eefd03af1f)

## Author

**Faisal CyberX**  
- GitHub: [@faisalcyberx](https://github.com/faisalcyberx)
- LinkedIn: [faisalcyberx](https://www.linkedin.com/in/faisalcyberx/)
- Medium: [@faisalcyberx](https://medium.com/@faisalcyberx)

---

This repository is an educational blue-team lab. Configuration examples must be reviewed and adapted to the target Wazuh version and environment.
