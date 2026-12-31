# joaquinbejar/homebrew-tap

Homebrew formulae for [ai-crew-sync](https://github.com/joaquinbejar/ai-crew-sync) —
the MCP coordination bus for a team's AI coding agents.

```bash
brew install joaquinbejar/tap/ai-crew-sync
```

Installs one binary that is the server, the operator CLI and the console
client. To run the bus itself, most people want the container image instead:

```bash
docker pull ghcr.io/joaquinbejar/ai-crew-sync
```

The formula is updated automatically when a release is published.

## iSCSIKit

[iSCSIKit](https://github.com/joaquinbejar/iSCSIKit) connects iSCSI LUNs as disks on Apple Silicon Macs:

```bash
brew install --cask joaquinbejar/tap/iscsikit
```

Then open the app and install its driver. This cask is updated by hand with each release.

## Contribution and Contact

### **Contact Information**
- **Author**: Joaquín Béjar García
- **Email**: jb@taunais.com
- **Telegram**: [@joaquin_bejar](https://t.me/joaquin_bejar)
- **Repository**: <https://github.com/joaquinbejar/homebrew-tap>

<!-- related-projects:start -->
## Related projects

Repositories by the same author that this project depends on, and repositories that depend on it.

### Depends on

| Repository | Description |
|------------|-------------|
| [ai-crew-sync](https://github.com/joaquinbejar/ai-crew-sync) | Shared coordination bus for teams of AI coding agents; the tap packages its CLI as a Homebrew formula. |

<!-- related-projects:end -->
