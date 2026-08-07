# Aitherium Homebrew Tap

```sh
brew tap aitherium/tap
brew install aither-adk
```

## Formulae

| formula | what it is |
|---|---|
| `aither-adk` | Agent Development Kit — agent runtime with typed memory, knowledge and code graphs, an ACP server, and an MCP server |

## Why a tap and not homebrew-core

homebrew-core's [acceptable-formulae](https://docs.brew.sh/Acceptable-Formulae)
policy requires an open-source license. `aither-adk` is Business Source License
1.1, so a tap is the correct venue rather than a consolation prize.

## Updating

`Formula/aither-adk.rb` is **generated** — it is maintained in the AitherOS
monorepo at `aither-adk/packaging/brew/aither-adk.rb` and mirrored here. Edit it
there.

The `resource` blocks are the whole dependency closure with each sdist's real
PyPI sha256, not just the direct dependencies:
`virtualenv_install_with_resources` installs *only* what is declared, so a
missing transitive dependency is not a warning — it is an `ImportError` the
first time someone runs the tool.
