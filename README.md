# SecuAudit

**Linux server security audit in under a minute.**

Fast Linux server security audit script for sysadmins and DevOps workflows.

SecuAudit is an early-version Bash tool for defensive operations on Linux servers and developer workstations. It is intentionally small, dependency-light, and easy to inspect before running.

## Why This Exists

Routine server checks should be easy to run and easy to understand. SecuAudit provides a quick local audit surface for SSH, users, ports, services, permissions, and update status without installing an agent.

The project is designed for practical learning, personal infrastructure, homelab maintenance, and small-team operations where transparent shell tooling is easier to review than a large platform.

## Key Features

- Run quick local Linux security checks
- Support human-readable or JSON output
- Sample listening ports and service state
- Check common configuration risks
- Write reports to an output path
- Avoid remote collection or credential access

## Use Cases

- Local server maintenance and backup routines.
- Developer workstation safety checks.
- Homelab and small-team operational workflows.
- Defensive security practice in a controlled environment.
- Auditable shell automation that can be reviewed before use.

## Requirements

- Linux or a Unix-like shell environment.
- Bash 4 or newer.
- Standard core utilities such as 	ar, ind, sha256sum, and mktemp depending on the command path.
- Optional dependencies documented by feature, such as openssl, clone, ssh-keygen, or ss.
- Permission to operate on the target paths and systems.

## Installation

Clone the repository and run the installer from the project root:

`ash
git clone https://github.com/alfisyahry/secuaudit.git
cd secuaudit
./install.sh
`

The installer creates a local command link when possible. It does not install external dependencies automatically.

## Quick Start

Start with a dry run:

`ash
secuaudit --json --dry-run
`

Show help:

`ash
secuaudit --help
`

Show version:

`ash
secuaudit --version
`

## Command Examples

`ash
secuaudit --json --dry-run
secuaudit --help
secuaudit --version
secuaudit --config config/config.example.env --dry-run
`

Review docs/usage.md and docs/examples.md for more examples.

## Configuration

Configuration is optional. Copy the example file and edit it locally:

`ash
cp config/config.example.env config/config.env
`

Do not commit local configuration files. Keep real paths, tokens, remote names, webhook URLs, and credentials outside the repository. Example values are placeholders only.

## Safety Model

- Defensive use only.
- Dry-run mode is available for reviewing risky workflows.
- Destructive actions require explicit confirmation flags.
- Dangerous paths such as empty paths, /, and broad system paths are rejected by safety helpers.
- The tool does not collect passwords, private keys, browser cookies, or unrelated credential material.
- External dependencies are checked at runtime and are not installed automatically.

## Security Notes

Use this tool only on systems and data you own or are authorized to administer. Read SECURITY.md before using the tool with important data. If a command involves backups, deletion, remote transfer, or local audit collection, test it on disposable data first.

## Limitations

- This is an early version and should be reviewed before production use.
- It is not a replacement for a full backup platform, SIEM, EDR, key management service, or incident response platform.
- Some checks are intentionally conservative and may require manual review.
- Remote behavior depends on user-managed configuration such as rclone remotes.

## Roadmap

- Add broader test fixtures.
- Add CI validation for shell syntax and safety tests.
- Improve reporting formats.
- Expand documentation with more real-world examples.
- Add package manager installation options if the tool stabilizes.

## FAQ

### Is this tool offensive security software?

No. It is defensive-only and intended for authorized local administration, backup, verification, and security learning.

### Does it install dependencies automatically?

No. It reports missing dependencies and leaves installation decisions to the operator.

### Can I use it in production?

Treat the current version as an MVP. Run dry-run mode first, test with non-critical data, and review the scripts before using it on important systems.

### Where should I put local secrets or real paths?

Use an untracked local config file such as config/config.env. Never commit real secrets, private keys, rclone configuration, or production paths.

## Contributing

See CONTRIBUTING.md for development setup, coding style, testing, and pull request expectations.

## License

MIT. See LICENSE.
