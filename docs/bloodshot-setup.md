# Bloodshot Setup and Integration

## Scope

This guide applies only to the standalone HANOUTY Ads Studio repository. It does not require or permit changes to the HANOUTY Android application repository.

## What Bloodshot is

Bloodshot is a code-first film studio written in Blood. It combines 3D, motion graphics, compositing, editing, and sound workflows. It is not a generic prompt-to-video service.

The upstream project is early software: its current README identifies Bloodshot 0.1.0 and targets Blood 0.0.23. APIs and project structure may change before 1.0. Always check the exact upstream version before building a film.

Official upstream repository:
https://github.com/anomalyco/bloodshot

## Supported prebuilt installation targets

The upstream README documents the installer for macOS arm64 and Linux x86_64:

```sh
curl -fsSL https://anoma.ly/release/bloodshot/cli/stable/install | sh
```

The installer places the standalone CLI in `~/.local/bin`. Ensure that directory is on PATH, then check:

```sh
bloodshot --help
```

Do not run the installer on an unsupported host. The upstream project also documents source-build workflows for other platforms; consult its current setup guide before attempting them.

## Source project workflow

The upstream first-film guide explains that Bloodshot 0.1.x source films are added inside a Bloodshot checkout, under `src/examples/`. A film entry point uses the `.blood` extension and a `namespace bloodshot.<short_name>` declaration.

For a source-based workflow, keep the Bloodshot checkout separate from this repository. For example, place both folders next to one another:

```text
workspace/
  Hanouty-ads/
  bloodshot/
```

The Bloodshot checkout is a build dependency, not a destination for HANOUTY Ads Studio files. Keep the authored campaign brief, shot plan, approved assets, and source-of-truth project files in this repository. When building, copy or stage the relevant film source into the documented location inside the separate Bloodshot checkout. Do not commit Bloodshot's toolchain, generated binaries, or render output here.

## First verification

From the Bloodshot checkout, follow its current setup instructions and use its own launcher. The upstream documentation currently shows these example commands:

```sh
./scripts/bloodshot setup
./scripts/bloodshot verify copper_relay
./scripts/bloodshot render copper_relay
```

These commands verify the upstream starter film only. They do not yet validate a HANOUTY campaign.

## Before creating a HANOUTY film

1. Record the installed Bloodshot version.
2. Read the matching first-film guide and a working example from that same revision.
3. Confirm the target platform, aspect ratio, duration, and whether voice-over will be added separately.
4. Keep Arabic on-screen copy out of the generated render if RTL shaping has not been verified; add it later in an RTL-capable editor.
5. Render a short proof before committing to a full campaign.

## Safety and separation

- Do not access, read, or modify the separate HANOUTY Android repository.
- Do not put passwords, API keys, customer data, or private shop information in this repository.
- Do not publish, schedule, message customers, or spend advertising money without explicit owner approval.
