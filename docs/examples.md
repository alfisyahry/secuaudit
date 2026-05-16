# Examples

## Basic Dry Run

`ash
secuaudit --json --dry-run
`

## Help And Version

`ash
secuaudit --help
secuaudit --version
`

## With Config

`ash
cp config/config.example.env config/config.env
secuaudit --config config/config.env --dry-run
`

Use disposable test paths while learning the tool. Avoid pointing early test runs at important production data.
