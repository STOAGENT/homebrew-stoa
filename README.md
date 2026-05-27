# homebrew-stoa

Official Homebrew tap for STOA Agent.

## Install

```bash
brew tap stoagent/stoa
brew install stoa-agent
```

Then:

```bash
stoa --version    # STOA Agent v0.14.4 (2026.5.27)
stoa              # start chatting (runs setup wizard on first run)
```

## Update

```bash
brew update
brew upgrade stoa-agent
```

## Uninstall

```bash
brew uninstall stoa-agent
brew untap stoagent/stoa
```

## Alternative install methods

If you don't use Homebrew, STOA Agent is also available via:

- **PyPI**: `pip install stoa-agent`
- **Windows (PowerShell)**: `iex (irm https://raw.githubusercontent.com/STOAGENT/stoa-agent/master/scripts/install.ps1)`
- **Linux / macOS (bash)**: `curl -fsSL https://raw.githubusercontent.com/STOAGENT/stoa-agent/master/scripts/install.sh | bash`

## Links

- Source repo: <https://github.com/STOAGENT/stoa-agent>
- Docs: <https://stoax.xyz/docs>
- PyPI: <https://pypi.org/project/stoa-agent/>

## License

The formula itself is MIT licensed. The packaged software (`stoa-agent`) is also MIT — see <https://github.com/STOAGENT/stoa-agent/blob/master/LICENSE>.
