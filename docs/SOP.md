# Standard Operating Procedure (SOP)
## VirusTotal Integration with Wazuh SIEM – Automated Threat Detection and Response

**Author:** Faisal CyberX  
**Platform:** Wazuh 4.14.x | Ubuntu Server 24.04 | Kali Linux agent | VirusTotal Community API  
**Lab directory:** `/var/tmp/FIM-Lab/`

> **Safety notice:** This procedure uses the EICAR anti-malware test file, not live malware. Active Response deletion is irreversible. Keep the response restricted to the dedicated lab directory and an isolated test endpoint. Never use a real malware sample for this exercise.

## 1. Objective

Integrate Wazuh File Integrity Monitoring (FIM) with VirusTotal hash reputation lookups. Detect known malicious test files, create Wazuh alerts, and demonstrate a controlled Active Response that removes only a file within `/var/tmp/FIM-Lab/`.

## 2. Architecture and prerequisites

| Component | Lab configuration |
|---|---|
| Wazuh Manager | Ubuntu Server 24.04 on AWS EC2 |
| SIEM | Wazuh 4.14.x |
| Endpoint | Kali Linux with Wazuh Agent |
| Threat intelligence | VirusTotal Community API |
| Monitoring | Wazuh FIM / Syscheck |
| Test sample | Official EICAR test file |
| Response | Custom Linux Active Response script |

Required: administrator access to the manager and endpoint, a connected agent, manager internet access, a VirusTotal Community account, and permission to use the API.

The VirusTotal Public API is rate-limited and subject to terms of use. Check the current policy and limits on VirusTotal's official documentation; do not assume historical quota figures remain current.

## 3. Phase 1 – Environment verification

### 3.1 Verify Wazuh Manager

On the manager:

```bash
sudo systemctl status wazuh-manager
```

Expected: `active (running)`.

### 3.2 Verify the Linux agent

On the Kali endpoint:

```bash
sudo systemctl status wazuh-agent
```

Expected: `active (running)`.

### 3.3 Verify agent connectivity

On the manager:

```bash
sudo /var/ossec/bin/agent_control -lc
```

Expected: the Kali agent appears as Active.

**Evidence**
- `01-wazuh-manager-status.png`
- `02-wazuh-agent-status.png`

## 4. Phase 2 – VirusTotal API configuration

1. Create or sign in to a VirusTotal Community account.
2. Open the profile's API Key section.
3. Copy the key and store it securely.
4. Do not paste the real key into this repository, screenshots, logs, or public articles.

**Evidence:** `03-virustotal-api-key-section.png` (API key must be fully hidden).

## 5. Phase 3 – Configure File Integrity Monitoring

### 5.1 Create the lab directory

On the Kali endpoint:

```bash
sudo mkdir -p /var/tmp/FIM-Lab
ls -ld /var/tmp/FIM-Lab
```

### 5.2 Configure the existing Syscheck block

Edit the agent configuration:

```bash
sudo nano /var/ossec/etc/ossec.conf
```

Within the existing `<syscheck>` block, ensure FIM is enabled and add:

```xml
<disabled>no</disabled>
<directories realtime="yes">/var/tmp/FIM-Lab</directories>
```

Do not create a duplicate `<syscheck>` block. Save and restart:

```bash
sudo systemctl restart wazuh-agent
sudo systemctl status wazuh-agent
```

Expected: agent active. Capture the directory configuration.

**Evidence:** `04-fim-directory-configuration.png`.

## 6. Phase 4 – Configure custom FIM rules

### 6.1 Check rule IDs

On the manager:

```bash
sudo grep -nE '100310|100311|100312|100313' /var/ossec/etc/rules/local_rules.xml
```

If any IDs are already defined, choose unused IDs and update all references consistently.

### 6.2 Add FIM rules

Add the following group inside the existing `local_rules.xml` structure (do not add another XML declaration or break the existing root structure):

```xml
<group name="syscheck,malware,virustotal,">
  <rule id="100310" level="7">
    <if_sid>554</if_sid>
    <field name="file">^/var/tmp/FIM-Lab/</field>
    <description>File added to VirusTotal monitored directory.</description>
  </rule>

  <rule id="100311" level="7">
    <if_sid>550</if_sid>
    <field name="file">^/var/tmp/FIM-Lab/</field>
    <description>File modified in VirusTotal monitored directory.</description>
  </rule>
</group>
```

Rule 100310 detects new-file FIM events; 100311 detects modifications in the monitored directory.

### 6.3 Validate rules

```bash
sudo /var/ossec/bin/wazuh-analysisd -t
```

Expected: no configuration or rule parsing errors.

**Evidence**
- `05-wazuh-custom-rules.png`
- `06-wazuh-rules-validation.png`

## 7. Phase 5 – Integrate VirusTotal

### 7.1 Add the integration to manager configuration

Edit:

```bash
sudo nano /var/ossec/etc/ossec.conf
```

Inside the existing `<ossec_config>` root element, add:

```xml
<integration>
  <name>virustotal</name>
  <api_key>YOUR_VIRUSTOTAL_API_KEY</api_key>
  <rule_id>100310,100311</rule_id>
  <alert_format>json</alert_format>
</integration>
```

Replace the placeholder locally with your own key. Never commit that value.

### 7.2 Protect the configuration

```bash
sudo chown root:wazuh /var/ossec/etc/ossec.conf
sudo chmod 640 /var/ossec/etc/ossec.conf
```

### 7.3 Restart and verify

```bash
sudo systemctl restart wazuh-manager
sudo systemctl status wazuh-manager
```

Expected: manager active.

### 7.4 Enable integration debug logging (optional troubleshooting)

Add this setting to `/var/ossec/etc/local_internal_options.conf`:

```ini
integrator.debug=1
```

Restart the manager and inspect:

```bash
sudo tail -n 10 /var/ossec/logs/integrations.log
```

Check logs only when a qualifying event has triggered an integration request.

**Evidence**
- `07-virustotal-integration-configuration.png`
- `08-wazuh-manager-running.png`
- `09-virustotal-integration-log.png`

## 8. Phase 6 – Prepare the EICAR test

EICAR is a standardized harmless anti-malware test file. It is not live malware.

On the Kali endpoint:

```bash
sudo curl -L -o /var/tmp/FIM-Lab/eicar.com https://secure.eicar.org/eicar.com
ls -lh /var/tmp/FIM-Lab/
sha256sum /var/tmp/FIM-Lab/eicar.com
```

Record the hash. The file may be removed automatically if Active Response is already enabled; if so, review the response logs before attempting another test.

**Evidence**
- `10-eicar-test-file-created.png`
- `11-eicar-file-sha256.png`

## 9. Phase 7 – Verify VirusTotal detection

### 9.1 Verify FIM event

In Wazuh Dashboard, open Threat Hunting / Events and search:

```text
rule.id:100310
```

Confirm the correct agent, file path, and hash fields.

### 9.2 Verify VirusTotal response

Search for:

```text
rule.groups:virustotal
```

or the positive detection rule:

```text
rule.id:87105
```

The standard VirusTotal integration may produce different outcomes depending on the hash and API response: invalid credentials, no record, no positive detections, or positive detections. A hash not found by VirusTotal is unknown, not safe.

### 9.3 Review the VirusTotal report

Search the recorded SHA-256 on VirusTotal and compare the report with the Wazuh event. Avoid uploading private or confidential files; this lab uses a known public test artifact.

**Evidence**
- `12-wazuh-fim-detection.png`
- `13-wazuh-virustotal-alert.png`
- `14-virustotal-file-analysis.png`

## 10. Phase 8 – Configure restricted Active Response

> **Destructive action:** This response deletes a file. Test only with EICAR in the isolated lab. Review the script and its path restrictions before enabling it.

### 10.1 Install jq on the endpoint

```bash
sudo apt update
sudo apt install jq -y
jq --version
```

### 10.2 Install the response script

Review `configurations/remove-threat.sh` in this repository. Copy it to the endpoint as:

```bash
sudo nano /var/ossec/active-response/bin/remove-threat.sh
```

The script validates the Wazuh Active Response handshake and only permits deletion of a direct child file within `/var/tmp/FIM-Lab/`. It rejects other paths. Do not broaden the allowed directory.

Set permissions:

```bash
sudo chmod 750 /var/ossec/active-response/bin/remove-threat.sh
sudo chown root:wazuh /var/ossec/active-response/bin/remove-threat.sh
```

### 10.3 Register the command and response on the manager

Add these blocks inside the existing manager `<ossec_config>` element:

```xml
<command>
  <name>remove-threat</name>
  <executable>remove-threat.sh</executable>
  <timeout_allowed>no</timeout_allowed>
</command>

<active-response>
  <disabled>no</disabled>
  <command>remove-threat</command>
  <location>defined-agent</location>
  <agent_id>004</agent_id>
  <rules_id>87105</rules_id>
</active-response>
```

For this lab, the EICAR/FIM alert is generated by the Kali agent and the script is installed on that same agent, so `<location>local</location>` is appropriate: Wazuh runs the response on the monitored endpoint that generated the alert. Use `<location>server</location>` only for a script installed on the manager. Use `<location>defined-agent</location>` with `<agent_id>004</agent_id>` only when the response must always run on a specifically selected agent. Verify the target before enabling deletion.

### 10.4 Add response-result rules

Add the following to the manager's existing `local_rules.xml`:

```xml
<group name="virustotal,active_response,">
  <rule id="100312" level="12">
    <if_sid>657</if_sid>
    <match>Successfully removed threat</match>
    <description>VirusTotal Active Response: Malicious file successfully removed.</description>
  </rule>

  <rule id="100313" level="10">
    <if_sid>657</if_sid>
    <match>Error removing threat</match>
    <description>VirusTotal Active Response: Failed to remove malicious file.</description>
  </rule>
</group>
```

Ensure the endpoint forwards `/var/ossec/logs/active-responses.log` to Wazuh if you expect manager-side custom rules to alert on these log messages. Follow the existing agent `<localfile>` configuration and do not create duplicate entries.

### 10.5 Validate and restart

On the manager:

```bash
sudo /var/ossec/bin/wazuh-analysisd -t
sudo systemctl restart wazuh-manager
```

On the endpoint:

```bash
sudo systemctl restart wazuh-agent
```

Expected: configuration validates and services return to active state.

**Evidence**
- `15-active-response-script.png`
- `16-active-response-configuration.png`
- `17-active-response-validation.png`

## 11. Phase 9 – Final detection and response validation

### 11.1 Trigger a controlled test

If EICAR was already removed, recreate it:

```bash
sudo curl -L -o /var/tmp/FIM-Lab/eicar.com https://secure.eicar.org/eicar.com
ls -l /var/tmp/FIM-Lab/eicar.com
```

The expected EICAR file size is 68 bytes. Do not execute the file.

### 11.2 Verify positive detection

In Wazuh Dashboard search:

```text
rule.id:87105
```

Confirm that the alert references the EICAR file and correct endpoint.

### 11.3 Verify response execution

On the endpoint:

```bash
sudo tail -n 10 /var/ossec/logs/active-responses.log
```

Expected success message:

```text
Successfully removed threat: /var/tmp/FIM-Lab/eicar.com
```

### 11.4 Verify file removal

```bash
ls -l /var/tmp/FIM-Lab/
```

Confirm `eicar.com` is absent.

### 11.5 Verify response alert

If the active-response log is collected by the agent and the custom rules are loaded, search:

```text
rule.id:100312
```

Rule 100313 is intended to identify a logged removal failure.

**Evidence**
- `18-virustotal-positive-detection.png`
- `19-active-response-execution.png`
- `20-malicious-file-removal-verification.png`
- `21-wazuh-response-success-alert.png`

## 12. Phase 10 – Troubleshooting

| Problem | Checks |
|---|---|
| Agent disconnected | `sudo systemctl status wazuh-agent`; verify manager connectivity |
| FIM event missing | Confirm the existing Syscheck block, monitored path, and agent status |
| Rule not loaded | Check ID conflicts and run `sudo /var/ossec/bin/wazuh-analysisd -t` |
| Invalid API key | Recheck the key privately; never paste it into a ticket or screenshot |
| API rate limit | Stop repeated tests and consult current VirusTotal API limits |
| No VirusTotal alert | Review manager integration logs and confirm the triggering rule IDs |
| Active Response not executing | Verify rule 87105, command registration, script path, permissions, and execution location |
| File not removed | Review endpoint `active-responses.log`, path validation, and script output |
| Response success alert missing | Confirm the endpoint forwards the active-response log and custom rules are loaded |

Useful commands:

```bash
# Manager integration activity
sudo tail -n 20 /var/ossec/logs/integrations.log

# Manager service logs
sudo journalctl -u wazuh-manager -n 20 --no-pager

# Endpoint Active Response log
sudo tail -n 10 /var/ossec/logs/active-responses.log

# Validate manager rules
sudo /var/ossec/bin/wazuh-analysisd -t
```

## 13. Phase 11 – Completion checklist

- [ ] Wazuh Manager is running.
- [ ] Linux Wazuh Agent is active.
- [ ] FIM monitors `/var/tmp/FIM-Lab/`.
- [ ] Custom FIM rules are loaded successfully.
- [ ] VirusTotal API key is configured securely.
- [ ] VirusTotal integration is operational.
- [ ] EICAR test file generates a FIM event.
- [ ] VirusTotal returns a positive detection for the test hash.
- [ ] Wazuh generates a malicious-file alert.
- [ ] Active Response executes successfully.
- [ ] Test file is removed from the monitored directory.
- [ ] Evidence screenshots are captured and sanitized.

Only mark a check complete after verifying it in the lab. A repository document cannot independently prove a live system's state.

## 14. Phase 12 – Evidence organization

Place real screenshots in the matching folders:

| Screenshot numbers | Folder |
|---|---|
| 01–02 | `screenshots/01-environment/` |
| 03 | `screenshots/02-virustotal-api/` |
| 04 | `screenshots/03-fim-configuration/` |
| 05–06 | `screenshots/04-detection-rules/` |
| 07–09 | `screenshots/05-integration/` |
| 10–14 | `screenshots/06-threat-detection/` |
| 15–21 | `screenshots/07-active-response/` |

Redact API keys, public IP addresses, private hostnames, usernames, and unrelated personal data. Never upload secrets.

## 15. Phase 13 – Publication

Suggested Medium title:

**VirusTotal Integration with Wazuh SIEM: Automated Threat Detection and Response**

Recommended article sections: introduction, project overview, architecture, prerequisites, API configuration, FIM, custom rules, integration, test results, Active Response, evidence, troubleshooting, and conclusion.

Related article: [Medium article](https://medium.com/@faisalcyberx/virustotal-integration-with-wazuh-siem-automated-threat-detection-and-response-a9eefd03af1f).

## References

- [Wazuh documentation](https://documentation.wazuh.com/current/)
- [Wazuh VirusTotal integration](https://documentation.wazuh.com/current/user-manual/capabilities/malware-detection/virus-total-integration.html)
- [Wazuh Active Response](https://documentation.wazuh.com/current/user-manual/capabilities/active-response/index.html)
- [VirusTotal API documentation](https://docs.virustotal.com/reference/overview)
- [EICAR official test file](https://www.eicar.org/download-anti-malware-testfile/)

---

**Important:** Validate every example against the installed Wazuh version and the actual lab topology. VirusTotal hash lookups are reputation checks, not proof that an unknown file is benign.