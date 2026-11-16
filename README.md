<h1 align="center">Auto Download</h1>

<p align="center">
  <strong>Watch folders and IRC announces to enqueue magnets and torrents.</strong>
</p>

<p align="center">
  <a href="https://github.com/krate-apps/fleet"><img src="https://img.shields.io/badge/Fleet-official%20extension-0B1220?logo=go&logoColor=white" alt="Fleet official extension" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue" alt="MIT" /></a>
  <img src="https://img.shields.io/badge/version-1.0.0-informational" alt="Version 1.0.0" />
  <img src="https://img.shields.io/badge/engine-rTorrent-brightgreen" alt="rTorrent" />
</p>

<p align="center">
  <a href="#configuration">Configuration</a> ·
  <a href="#install">Install</a> ·
  <a href="https://github.com/krate-apps/fleet">Fleet</a> ·
  <a href="https://github.com/krate-apps/fleet-official-bucket">Official bucket</a> ·
  <a href="https://github.com/krate-apps/fleet-official-bucket/blob/main/extensions.md">All extensions</a> ·
  <a href="https://github.com/krate-apps/fleet/blob/main/docs/developer/create-extension.md">Create an extension</a>

</p>

---

<p align="center"><code>org.fleet.autodownload</code> · official Fleet extension · SDK worker package</p>


<!-- fleet-config:start -->
## Configuration

Turn this extension **on/off** with **Extensions → Activate / Deactivate**. There is no separate Enabled checkbox in settings; Apply only saves options. After a Fleet host upgrade, use **Reload workers** if RPC returns `extension worker not active`.

### Parameters

#### Advanced DSL (fallback)

IRC announce filters and grab history — use the first-party Configure view for day-to-day work.

| Parameter | Type | Required | Notes |
| --- | --- | --- | --- |
| Paused (`paused`) | boolean | no | — |
| Dry run (`dryRun`) | boolean | no | — |
| Watch scan interval (seconds) (`intervalSec`) | number | yes | — |
| Start torrents after add (`start`) | boolean | no | — |
| Remove watched file after successful add (`removeAfterAdd`) | boolean | no | — |
| Grab journal retention (`grabRetention`) | number | no | Max grab history entries (1–5000, default 500). |
| Watch directories (`dirsText`) | textarea | no | One absolute path per line under download_roots. Prefer the first-party Auto Download Configure UI. |
| IRC servers (`ircServersText`) | textarea | no | One per line: id\|host\|port\|tls\|nick\|pass\|nickserv\|channels\|on |
| Filters (`filtersText`) | textarea | no | One JSON object per line. Prefer the structured Auto Download Configure UI. |

### Actions

| Action | Notes |
| --- | --- |
| Scan watch dirs now | Primary; Target: `global` |
| Restart IRC | Target: `global` |
| Show grab history | Target: `global` |
| Show IRC status | Target: `global` |
| Test filter (see Configure UI) | Target: `global` |
| Export servers/filters JSON | Target: `global` |

### Additional UI

The Configure UI is a first-party screen (not only the declarative form):

- **Paused** — temporarily stop grabs while the worker stays activated.
- **Dry-run** — match filters without enqueueing.
- **Watch directories** — paths under download roots polled for `.torrent` / magnets.
- **IRC servers** — host, port, TLS, nick, channels; each server can be enabled independently.
- **Filters** — title/regex/label rules per server or channel; each filter can be enabled independently.
- **Export / import** — JSON of IRC servers + filters (secrets omitted on export).

<!-- fleet-config:end -->

## Install

Requires a running [Fleet](https://github.com/krate-apps/fleet) host (rTorrent via SCGI).

### From the Official bucket

1. Enable the **Fleet Official** bucket (`org.fleet.official`) if it is not already on.
2. Open **Extensions** → find **`org.fleet.autodownload`** → Install.
3. Configure from the extension’s page / Configure UI.

Listings live in [`fleet-official-bucket`](https://github.com/krate-apps/fleet-official-bucket) (`bucket/org.fleet.autodownload.json`).  
`package.url` / `sha256` are filled when a GitHub Release asset is published.

### Local development

```bash
make build
```

Place the built worker under Fleet’s `extensions-src/` (or install from the Official bucket).

## Package layout

```text
fleet-ext-autodownload/
  fleet.ext.yaml          # manifest (id, capabilities, frontend/backend)
  ui/extension.json       # declarative UI
  bin/*-worker            # JSON-RPC worker (stdin/stdout), when present
  cmd/                    # Go worker sources, when present
  LICENSE
```

## Related

| | |
| --- | --- |
| Host | [krate-apps/fleet](https://github.com/krate-apps/fleet) |
| Docs | [Create an extension](https://github.com/krate-apps/fleet/blob/main/docs/developer/create-extension.md) |
| All extensions | [Catalogue](https://github.com/krate-apps/fleet-official-bucket/blob/main/extensions.md) |
| Bucket listing | [fleet-official-bucket/bucket/org.fleet.autodownload.json](https://github.com/krate-apps/fleet-official-bucket/blob/main/bucket/org.fleet.autodownload.json) |
| Manifest API | `>=1.0.0 <2.0.0` |

---

<p align="center">
  Developed by the <a href="https://runkrate.com">Krate</a> team.<br />
  Released under the MIT License.
</p>

## Pack / release

```bash
make pack   # dist/<id>-linux-amd64.tar.gz + dist/SHA256SUMS
```

Tag `v*` to run `.github/workflows/release.yml` (uploads archive + `SHA256SUMS`).
