# SpaceProgramXR

A PICO OS 6 XR app built with Unity for the [Build with AI – PICO Space Program](https://pico-space-program.devpost.com/) hackathon (Unity track).

> Status: scaffold only. Created from the official PICO `PICOXR` template via `pico-cli project create --sdk-type unity --mode picoxr`.

## Stack

| Piece | Version |
| --- | --- |
| Unity Editor | 6000.6.9f1 (Apple silicon) |
| PICO Unity SDK | `com.bytedance.pico.xr` from Pico-Developer/PICO-Unity-SDK `#main` |
| PICO SpatialAdapter | 6.2.0, embedded in `Packages/` with a Unity 6.6 patch (see below) |
| XR Interaction Toolkit | 3.7.0 (template shipped 3.4.0, which doesn't compile on 6.6) |
| XR Hands | 1.7.3 |
| Input System | 1.20.1 |
| URP | 17.3.0 |
| pico-cli | 0.7.0 |
| Template | Pico-Developer/PICO-Unity-Project-Templates @ efae9a63 |

## Unity 6.6 compatibility notes

PICO's template targets Unity 6000.3.25f1. On 6000.6.x, two changes were needed:

- `com.unity.xr.interaction.toolkit` 3.4.0 → 3.7.0. 3.4.0 uses `EntityId`/`GetInstanceID` APIs that 6.6 turns into errors.
- `com.bytedance.pico.spatialadapter` is vendored from Pico-Developer/PICO-Unity-SDK@673b0f84 (6.2.0) into `Packages/`. `Exporter/Editor/Settings/SpatialAdapterRuntimeSettings.cs` uses `objectReferenceEntityIdValue` under `#if UNITY_6000_6_OR_NEWER`. Drop the vendored copy once upstream supports 6.6.

## Build & run (PICO Emulator)

Prereqs: Unity 6000.6.9f1 with Android Build Support (SDK/NDK/OpenJDK), Node ≥ 20, `@picoxr/pico-cli`.

```bash
source ~/Development/SpaceProgram/env.sh
pico-cli doctor
```

1. Open this folder in Unity 6000.6.9f1 and switch the platform to **Android**.
2. Build an APK (File → Build Profiles → Android → Build) into `Builds/`.
3. Start the emulator and install the APK:

```bash
pico-cli emulator start
pico-cli app install Builds/SpaceProgramXR.apk
pico-cli app launch com.spaceprogram.xr
```

## Hackathon submission checklist

- [ ] Public or private GitHub repo (if private, add `picospaceprogram-judge` as a read-only collaborator)
- [ ] License shown in the repo's About section (pick one, e.g. MIT)
- [ ] Installable APK attached as a GitHub Release, left unchanged until winners are announced
- [ ] Testing instructions (this README)
- [ ] Public YouTube demo under 3 minutes, captured in the PICO Emulator
- [ ] Devpost form: inspiration, how it was built (AI tools and models used), track = Unity, award categories
- [ ] PICO developer account and PICO Developer Discord joined
- Deadline: **Feb 1, 2027, 12:00 PM PST**

Judging is 25% each: Innovation & Creativity, Spatial Experience Design, Technical Implementation, and Polish & Presentation.

## AI tooling used

- Claude Code (Claude Opus 5.5): project setup and scaffolding
