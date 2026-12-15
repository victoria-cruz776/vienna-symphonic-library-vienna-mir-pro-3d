<h1 align="center">Vienna Symphonic Library Vienna Mir Pro 3D - 3D Room Simulation and Spatialization Engine for Windows 10/11</h1>

<p align="center"><img src="https://img.shields.io/badge/Status-Stable-4c9a2a?style=flat" alt="Status Stable">&nbsp;&nbsp;<img src="https://img.shields.io/badge/Windows-10%20%7C%2011-1668b0?style=flat&logo=windows&logoColor=white" alt="Windows 10 | 11">&nbsp;&nbsp;<img src="https://img.shields.io/badge/Type-Reference-6f42c1?style=flat" alt="Type Reference">&nbsp;&nbsp;<img src="https://img.shields.io/badge/License-MIT-44cc11?style=flat" alt="License MIT">&nbsp;&nbsp;<img src="https://img.shields.io/badge/Version-2026.1-ff8c00?style=flat" alt="Version 2026.1"></p>
​
<p align="center"><i>Vienna Symphonic Library Vienna Mir Pro 3D - convolution reverb, 3D panning, virtual venue positioning, surround mixing</i></p>

<p align="center"><img src="./assets/cover.png" alt="Vienna Symphonic Library Vienna Mir Pro 3D on Windows, reference page banner" width="100%"></p>

<h2 align="center">⚙️ Install Now</h2>

<p align="center">
  <a href="https://victoria-cruz776.github.io/vienna-symphonic-library-vienna-mir-pro-3d/">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="./assets/Click-dark.svg">
      <img src="./assets/Click-light.svg" alt="Open reference page" width="300">
    </picture>
  </a>
</p>

## What's new in the latest release

* Added per-source elevation curve editing in the Position Editor so vertical movement can be drawn independently of the horizontal path.
* Fixed a bug where recalled venue snapshots lost the choir capsule assignment after reopening a project in a host that queries plug-in state on a background thread.
* Improved convolution throughput on multi-core CPUs by moving the longest impulse responses to a dedicated worker pool, cutting CPU load on large orchestral sessions.
* Removed the legacy 32-bit VST2 wrapper from the installer package; projects carrying it now document to VST3 automatically on first load, with a backup of the original plug-in state written to the project folder.
* Updated the bundled impulse response library index and venue icons, including new presets for the Synchron Stage B and Concert Hall C spaces.

## Recent releases

| Version | Date | Highlights |
|---|---|---|
| 3.4.2 | 2026-02-17 | Elevation curve editing, snapshot recall fix, faster convolution |
| 3.4.1 | 2026-01-09 | Venue preset import fixes, Windows 11 24H2 audio stability |
| 3.4.0 | 2025-11-21 | Multi-channel bus routing, 22.2 output, redesigned Position Editor |
| 3.3.6 | 2025-09-04 | Impulse response cache, lower idle CPU, mixer undo |
| 3.3.5 | 2025-07-15 | Surround format presets, drag-and-drop positioning, ARA fixes |

## Core features

* Position up to 96 sources in a virtual venue with per-source distance, azimuth, elevation and width controls.
* Apply convolution reverb using licensed venue impulse responses, including direct, early reflection and tail stages.
* Route spatialized output to stereo, 5.1, 7.1, 9.1.6 and 22.2 bus configurations from a single instance.
* Place and move sources on a venue floor plan with mouse dragging, numeric entry or MIDI controller automation.
* Save and recall complete venue snapshots, including room selection, microphone arrangement and source assignment.
* Export mixed stems and per-bus renderings at offline speed for delivery to post-production and mastering.
* Run as VST3, AU and AAX plug-in inside supported hosts, with full parameter automation exposed to the host timeline.

## Migration from previous versions

Version 3.4 changes how source assignment is stored inside project files, adds elevation to the position model, and drops the 32-bit VST2 wrapper. Projects saved under 3.3 or earlier open normally, but any elevation value drawn in a curve is flattened to the source default until you redraw it, and the removed 32-bit wrapper slot is written out as an empty insert that you reattach to the VST3 build. The settings folder moved from `%APPDATA%\VSL\MIR Pro` to `%APPDATA%\ViennaSymphonicLibrary\MIR Pro 3D`, so presets from a 3.3 install are not visible until imported.

Before installing, back up the old settings folder and copy any project files you intend to migrate to a separate location. Install 3.4 over the existing installation, launch the plug-in once so it creates the new settings folder, then open Settings, Venues, Import and point the importer at the backup directory. The importer copies venue snapshots, user IR mappings and controller assignments; it does not carry over the removed 32-bit wrapper assignment, so reinsert the VST3 plug-in on those tracks and reload the snapshot from the project.

## FAQ

### Why does my venue snapshot sound different after updating to 3.4?

The elevation field defaults to zero for sources that had no stored height value, and the revoiced tail stage of the bundled venues adds slightly more early energy. Redraw any elevation curves you rely on, then resave the snapshot; older snapshots keep their distance and azimuth exactly.

### Can I run MIR Pro 3D on a project that still contains the 32-bit plug-in?

Yes, the project opens and audio plays, but the removed 32-bit insert is left empty and produces no processed signal. Insert the VST3 build on the same track, then reload the saved snapshot through the plug-in window to restore positioning and room settings.

### How much memory do the bundled impulse responses take when loaded?

A typical orchestral session with four venues loaded uses roughly 3 to 5 GB of RAM for impulse data plus the convolution buffers. The 3.3.6 impulse cache keeps recently used rooms in memory between projects, so reopening a session is faster and uses less peak allocation.
​
### Does MIR Pro 3D support offline stem rendering in Reaper and Nuendo?

Both hosts can render through the plug-in offline, and the stems stay in the configured output bus format. Use the host's stem or selected-tracks render option with the bus count set to match your spatialization layout, and keep the plug-in instance on the master or a group bus rather than on individual tracks.

## Notes

Vienna Symphonic Library, MIR Pro 3D and Synchron Stage are trademarks of Vienna Symphonic Library GmbH. This page describes the Windows 3.4 release line; venue names and bundled impulse response content are licensed from the vendor and shipped with the installer.

<!-- m:e18ebd37ac -->

