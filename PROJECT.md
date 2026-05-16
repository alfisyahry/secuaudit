# SecuAudit Project Notes

## Problem Statement

Routine server checks should be easy to run and easy to understand. SecuAudit provides a quick local audit surface for SSH, users, ports, services, permissions, and update status without installing an agent.

## Target Users

- Developers who maintain Linux workstations or small servers.
- Sysadmins who prefer readable shell tooling.
- DevOps practitioners who need simple operational helpers.
- Security learners practicing defensive workflows in a lab.
- Homelab owners who want practical automation without a large platform.

## Core Workflow

1. Read the README and security policy.
2. Review config/config.example.env and create a local untracked config file only if needed.
3. Run the main command with --dry-run against test data.
4. Review logs, output paths, and planned actions.
5. Run against real targets only after the behavior is understood.

## Main Command

`ash
secuaudit --json --dry-run
`

## Folder Structure

`	ext
.
|-- bin/                 Command entrypoint
|-- lib/                 Shared shell helpers
|-- config/              Safe example configuration
|-- docs/                Usage, configuration, examples, and security notes
|-- examples/            Small runnable examples
|-- tests/               Smoke and safety tests
|-- install.sh           Local installer
|-- uninstall.sh         Local uninstaller
|-- README.md            User documentation
|-- SECURITY.md          Security policy
|-- CONTRIBUTING.md      Contribution guide
|-- CHANGELOG.md         Release notes
-- LICENSE              MIT license
`

## Important Files

- in/secuaudit: main executable command.
- lib/common.sh: shared option, config, and version helpers.
- lib/logger.sh: structured logging helpers.
- lib/safety.sh: dry-run, path, root-user, and confirmation guards.
- config/config.example.env: safe template with placeholder values.
- 	ests/smoke-test.sh: basic command behavior validation.
- 	ests/safety-test.sh: safety guard validation.

## Security Model

SecuAudit is defensive-only. It must not include exploit code, persistence, evasion, credential theft, or destructive default behavior. Risky workflows must support dry-run review. Destructive actions must require explicit confirmation flags and clear operator intent.

## Known Limitations

- Early-version shell implementation with conservative checks.
- Limited platform coverage beyond Linux and Unix-like shells.
- No automatic dependency installation.
- Some workflows rely on external tools such as OpenSSL, rclone, ssh-keygen, or system networking utilities.
- Manual review is still required for important operational decisions.

## Future Development Ideas

- Add CI for syntax checks, smoke tests, and safety tests.
- Add more fixtures for realistic test scenarios.
- Improve structured report output.
- Expand examples for common server and workstation workflows.
- Add release packaging when the interface is stable.

## Maintenance Notes

- Keep the command interface simple and documented.
- Preserve defensive-only scope.
- Keep example configuration free of real credentials.
- Update tests when adding flags or safety-sensitive behavior.
- Review changes to deletion, sync, backup, restore, and audit paths carefully.
