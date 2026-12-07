# Architecture and Data Flow

## Components

- **Linux endpoint:** Kali Linux running the Wazuh Agent.
- **Wazuh Manager:** Ubuntu Server 24.04 running Wazuh 4.14.x.
- **FIM:** Syscheck watches `/var/tmp/FIM-Lab/` and records file activity and hashes.
- **VirusTotal:** The manager integration queries file reputation using the hash from qualifying FIM alerts.
- **Active Response:** A custom script is invoked for a positive VirusTotal detection and is restricted to the dedicated lab folder.

## Workflow

1. A file is created or modified in the monitored directory.
2. FIM produces an event; custom rules 100310 and 100311 identify new and modified files.
3. The VirusTotal integration receives qualifying JSON alerts and performs a hash reputation lookup.
4. A positive result is represented by the installed VirusTotal rule (commonly rule 87105; verify the installed ruleset).
5. The configured Active Response command invokes the endpoint script.
6. The script validates the Active Response handshake and restricts removal to a direct child file in `/var/tmp/FIM-Lab/`.
7. The response log is collected and custom rules 100312/100313 can report success or failure.

## Trust boundaries and safety

- Keep the API key on the manager and outside version control.
- Do not send confidential files to public scanning services without authorization. This lab uses the public EICAR test artifact.
- A no-result VirusTotal response is unknown, not a clean verdict.
- The response script is destructive. Test in an isolated lab, validate the target path, and verify the command runs on the intended endpoint.
- The Active Response location must match the intended execution host. `local` runs on the monitored endpoint that generated the alert; `server` runs on the manager; `defined-agent` targets a fixed agent using `agent_id`. In this lab, the Kali endpoint generates the FIM event and hosts the script, so `local` is the intended location.

## Architecture summary

```text
Kali Linux endpoint                         Wazuh Manager (Ubuntu)
+-----------------------+                   +--------------------------+
| /var/tmp/FIM-Lab/      |  FIM event        | Syscheck / Analysis      |
| EICAR test file        | ----------------> | Rules 100310 / 100311    |
+-----------------------+                   +------------+-------------+
                                                         |
                                                         v
                                              VirusTotal integration
                                                         |
                                                  hash reputation
                                                         |
                                                         v
                                              VirusTotal public API
                                                         |
                                           positive result / rule 87105
                                                         |
                                                         v
                                           Active Response command
                                                         |
                                        (must execute on intended host)
                                                         |
                                                         v
                                      remove-threat.sh (path restricted)
                                                         |
                                                         v
                                  active-responses.log / result rules
                                       100312 success / 100313 failure
```

