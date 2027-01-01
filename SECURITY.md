# Security Policy

## Supported versions

Only the latest release receives security fixes. Upgrade to it before reporting.

## Reporting a vulnerability

Do not open a public issue, pull request or discussion.

[Report it privately](https://github.com/brpaz/structure-tests-action/security/advisories/new), from the **Security** tab, **Report a vulnerability**. If that button is missing, email <oss@brunopaz.dev>. Include:

- Affected version or commit
- Steps to reproduce, or a proof of concept
- Impact: what an attacker gains, and what they need first
- Relevant configuration and logs, with secrets removed
- A suggested fix, if you have one

## What to expect

These are targets, not guarantees.

| Step | Target |
| --- | --- |
| Acknowledgement | 7 days |
| Assessment: accepted or declined, with the reason | 14 days |
| Fix for an accepted report | 90 days, sooner for critical ones |

## Disclosure

The fix is released first, then the advisory is published, with a CVE where it applies. Please keep the report private until the fix is released, or for 90 days, whichever comes first. Reporters are credited unless they ask not to be.

## Scope

In scope: the code and the release artifacts of this repository.

Out of scope:

- Vulnerabilities in dependencies that this project does not expose. Report them upstream
- Scanner output without a demonstrated impact
- Denial of service by sheer volume of traffic
- Social engineering

## Testing

Test only against your own installation. Do not access or change other people's data, or disrupt a running service.
