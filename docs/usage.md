# Usage

Show help:

`ash
secuaudit --help
`

Run a safe dry run:

`ash
secuaudit --json --dry-run
`

Use a local config file:

`ash
secuaudit --config config/config.env --dry-run
`

## Standard Options

- --help: show command help.
- --version: show version.
- --dry-run: simulate planned actions where supported.
- --config FILE: load optional local configuration.
- --verbose: enable debug logging.

## Recommended Workflow

1. Start with --help.
2. Run with --dry-run on test data.
3. Review the output and safety notes.
4. Run against real targets only after confirming paths and configuration.
