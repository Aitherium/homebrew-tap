# Aitherium Homebrew Tap

```sh
brew tap aitherium/tap
brew install awdk
```

## Formulae

| formula | what it is |
|---|---|
| `awdk` | Agent Development Kit — agent runtime with typed memory, knowledge and code graphs, an ACP server, and an MCP server |
| `aither-adk` | Deprecated compatibility alias that installs `awdk` |

## Why a tap and not homebrew-core

homebrew-core's [acceptable-formulae](https://docs.brew.sh/Acceptable-Formulae)
policy requires an open-source license. `awdk` is Business Source License
1.1, so a tap is the correct venue rather than a consolation prize.

## Updating

`Formula/awdk.rb` is **generated** — it is maintained in the AitherOS
monorepo at `awdk/packaging/brew/awdk.rb` and mirrored here. Edit it
there.

The `resource` blocks are the whole dependency closure with each sdist's real
PyPI sha256, not just the direct dependencies:
`virtualenv_install_with_resources` installs *only* what is declared, so a
missing transitive dependency is not a warning — it is an `ImportError` the
first time someone runs the tool.

<!-- aitherium-ecosystem:start -->
## Aitherium open-source ecosystem

This repo is one piece of a connected set. Public under MIT / BSL-1.1 / MITNC-1.0 licenses (see each repo's `LICENSE`):

| repo | what it is | pages |
|---|---|---|
| [awrecover](https://github.com/Aitherium/awrecover) | Labelled snapshots with an all-or-nothing restore | [docs](https://aitherium.github.io/awrecover/) |
| [awshare](https://github.com/Aitherium/awshare) | Publish an artifact and fetch it back verified | [docs](https://aitherium.github.io/awshare/) |
| [awseal](https://github.com/Aitherium/awseal) | Sign an artifact so a stranger can verify it | [docs](https://aitherium.github.io/awseal/) |
| [awnode](https://github.com/Aitherium/awnode) | Lightweight local gateway — your apps to backends you chose | [docs](https://aitherium.github.io/awnode/) |
| [awnix](https://github.com/Aitherium/awnix) | A bootable, immutable Linux base for agent-run machines | [docs](https://aitherium.github.io/awnix/) |
| [awdk](https://github.com/Aitherium/awdk) | Build AI agent fleets — 3 lines, any backend | [docs](https://aitherium.github.io/awdk/) |
| [awskills](https://github.com/Aitherium/awskills) | Free agent skills, scripts & automations | [docs](https://aitherium.github.io/awskills/) |
| [AitherZero](https://github.com/Aitherium/AitherZero) | PowerShell 7+ automation framework | [docs](https://aitherium.github.io/AitherZero/) |
| [awgit](https://github.com/Aitherium/awgit) | Semantic version control on top of git | [docs](https://aitherium.github.io/awgit/) |
| [awgraph](https://github.com/Aitherium/awgraph) | Code knowledge graph for AI agents | [docs](https://aitherium.github.io/awgraph/) |
| [aitherkvcache](https://github.com/Aitherium/aitherkvcache) | Near-optimal KV cache quantization | [docs](https://aitherium.github.io/aitherkvcache/) |
| [awrelay](https://github.com/Aitherium/awrelay) | Agent-to-agent messaging over any chat server | [docs](https://aitherium.github.io/awrelay/) |
| [awm](https://github.com/Aitherium/awm) | A small world model (LeWM JEPA + MLP) to bootstrap your own | [docs](https://aitherium.github.io/awm/) |
| [awsh](https://github.com/Aitherium/awsh) | Unified MIT AI terminal shell (`awsh-tui` / `@aitherium/awsh`) | — |
| [homebrew-tap](https://github.com/Aitherium/homebrew-tap) | `brew tap aitherium/tap` | — |

Built by [Aitherium](https://aitherium.com).
<!-- aitherium-ecosystem:end -->
