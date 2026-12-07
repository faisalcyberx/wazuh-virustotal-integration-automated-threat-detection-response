# Detection and Response Logic

## FIM rules

Add these rules inside the existing manager `local_rules.xml` structure. Check for ID conflicts first.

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

- **100310:** New file under the monitored directory.
- **100311:** Modified file under the monitored directory.

## VirusTotal integration

The manager integration listens to qualifying FIM rule IDs and uses the VirusTotal API key to look up the file hash.

```xml
<integration>
  <name>virustotal</name>
  <api_key>YOUR_VIRUSTOTAL_API_KEY</api_key>
  <rule_id>100310,100311</rule_id>
  <alert_format>json</alert_format>
</integration>
```

Keep the real API key out of this repository. The standard positive detection rule is commonly 87105; verify its availability and behavior in the deployed Wazuh version.

## Active Response rules

The response script logs messages to `/var/ossec/logs/active-responses.log`. If that log is collected by the agent and decoded as expected, the following custom rules can create manager alerts:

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

Verify the parent rule and log decoder on the actual deployment before relying on these rules.

## Active Response registration example

```xml
<command>
  <name>remove-threat</name>
  <executable>remove-threat.sh</executable>
  <timeout_allowed>no</timeout_allowed>
</command>

<active-response>
  <disabled>no</disabled>
  <command>remove-threat</command>
  <location>local</location>
  <rules_id>87105</rules_id>
</active-response>
```

**Important topology note:** Wazuh `local` executes the response on the monitored endpoint that generated the alert. That is the intended configuration when the Kali agent generates the FIM event and stores `remove-threat.sh`. Use `server` for manager-side execution, or `defined-agent` plus `<agent_id>` for a fixed agent. Verify the target before enabling file deletion.

## Validation queries

| Purpose | Dashboard query |
|---|---|
| FIM file creation | `rule.id:100310` |
| VirusTotal group events | `rule.groups:virustotal` |
| Positive VirusTotal result | `rule.id:87105` |
| Successful response | `rule.id:100312` |
| Failed response | `rule.id:100313` |

A VirusTotal lookup that returns no report is not evidence that a file is harmless.