# iOS & Apple Silicon On-Device AI RAM & Jetsam Matrix

A community-maintained, machine-readable reference mapping **hardware RAM**, **practical iOS / iPadOS Jetsam memory ceilings**, and **offline on-device AI compatibility** across iPhone 13 through iPhone 18 Pro Max / iPhone Air, M-series iPads, and Apple Silicon Macs.

👉 **Interactive Calculator:** [dotislash.app/ram-checker](https://dotislash.app/ram-checker/) (supports deep-links like `?device=iphone-17-pro-max`)

---

## Why Hardware RAM ≠ Usable On-Device AI Memory on iOS

Unlike macOS—which can page inactive memory to NVMe swap—**iOS does not swap Metal GPU buffers to flash storage** and enforces strict per-process **Jetsam** memory ceilings. iOS reserves RAM for the kernel, SpringBoard, display/camera framebuffers, and active background daemons. If a local AI app allocates beyond the foreground Jetsam limit, iOS terminates the process immediately (`EXC_RESOURCE`).

Apps signed with Apple's public `com.apple.developer.kernel.increased-memory-limit` entitlement unlock higher foreground ceilings on 6 GB, 8 GB, and 12 GB devices, which are reflected in the practical ceilings below.

---

## Apple Device RAM & Practical Ceiling Matrix

Machine-readable version: [`devices.json`](./devices.json)

| Device | SoC | Hardware RAM | Practical App Ceiling (Est.) | On-Device AI Headroom Tier |
|---|---|---:|---:|---|
| **iPhone 13 / 13 mini / SE (3rd gen)** | A15 Bionic | 4 GB | ~2.0–2.4 GB | Compact companion (1B–2B class) |
| **iPhone 13 Pro / 13 Pro Max** | A15 Bionic | 6 GB | ~3.6–4.0 GB | Balanced mid-tier (3B–4B class) |
| **iPhone 14 / 14 Plus** | A15 Bionic | 6 GB | ~3.6–4.0 GB | Balanced mid-tier (3B–4B class) |
| **iPhone 14 Pro / 14 Pro Max** | A16 Bionic | 6 GB | ~3.6–4.0 GB | Balanced mid-tier (3B–4B class) |
| **iPhone 15 / 15 Plus** | A16 Bionic | 6 GB | ~3.6–4.0 GB | Balanced mid-tier (3B–4B class) |
| **iPhone 15 Pro / 15 Pro Max** | A17 Pro | 8 GB | ~5.5–6.2 GB | Large / sparse 8 GB+ offline tier (up to 35B class) |
| **iPhone 16 / 16 Plus / 16e** | A18 | 8 GB | ~5.5–6.2 GB | Large / sparse 8 GB+ offline tier (up to 35B class) |
| **iPhone 16 Pro / 16 Pro Max** | A18 Pro | 8 GB | ~5.5–6.2 GB | Large / sparse 8 GB+ offline tier (up to 35B class) |
| **iPhone 17** | A19 | 8 GB | ~5.5–6.2 GB | Large / sparse 8 GB+ offline tier (up to 35B class) |
| **iPhone Air** | A19 Pro | 12 GB | ~8.5–9.2 GB | Flagship 12 GB offline tier (35B class + direct vision) |
| **iPhone 17 Pro / 17 Pro Max** | A19 Pro | 12 GB | ~8.5–9.2 GB | Flagship 12 GB offline tier (35B class + direct vision) |
| **iPhone 18 Pro / 18 Pro Max** | A20 Pro | 12 GB | ~8.5–9.2 GB | Flagship 12 GB offline tier (35B class + direct vision, +50% bandwidth) |
| **iPad Air (M1 / M2 / M3)** | M1–M3 | 8 GB | ~5.8–6.4 GB | Large / sparse 8 GB+ offline tier |
| **iPad Pro (M1 / M2 / M4, 8 GB)** | M1 / M2 / M4 | 8 GB | ~5.8–6.4 GB | Large / sparse 8 GB+ offline tier |
| **iPad Pro (M1 / M2 / M4, 16 GB)** | M1 / M2 / M4 | 16 GB | ~11.5–12.5 GB | Desktop-class tablet offline tier |
| **Apple Silicon Mac (8 GB)** | M1–M4 | 8 GB | ~6 GB wired GPU | Unified memory (~75% default GPU limit) |
| **Apple Silicon Mac (16 GB)** | M1–M4 | 16 GB | ~12 GB wired GPU | Comfortable offline 35B class + multitasking |
| **Apple Silicon Mac (24–36 GB)** | M2–M4 Pro | 24–36 GB | ~18–27 GB wired GPU | High-bandwidth workstation offline AI |
| **Apple Silicon Mac (48–128 GB)** | M1–M4 Max/Ultra | 48–128 GB | ~36–96 GB wired GPU | Large multi-document / workstation offline AI |

> **Note:** Actual headroom varies slightly with iOS version, active background apps, thermal state, and whether `com.apple.developer.kernel.increased-memory-limit` is enabled. Measure your own device with [`iOSMemoryProbe.swift`](./iOSMemoryProbe.swift).

---

## Offline iOS AI Apps Comparison (Alphabetical)

An objective, PR-friendly summary of active offline/on-device iOS AI apps. Corrections and new entries are welcome via Pull Request.

| App | Pricing Model | Model Selection | Notable Strengths | Offline / Airplane Mode |
|---|---|---|---|---|
| **Atomic Chat** | Free / Open-source | Multi-format (GGUF, MLX, ONNX) | Cross-platform mobile & desktop client with custom KV compression and personas | Yes |
| **DocuMind** | Freemium / App Store | On-device small RAG models | Focused offline PDF/note chat with inline citations and built-in document scanner | Yes |
| **[Dotislash](https://dotislash.app/)** | Free forever (`Dot`); `Pro` $59.99/yr (14-day trial) or $149.99 lifetime | Auto-matched by device RAM (`Dot`, `Standard` 6 GB, `Pro` 35B on 8 GB+) | Zero-setup private AI agent: offline PDF/Word/Excel/PPT/EPUB reader, editable PPTX/DOCX creation, local Python math, offline neural voice, Face ID lock, 1-tap offline first aid | Yes (verifiable in Airplane Mode) |
| **Enclave AI** | Free download + optional Pro subscription | Curated local models + optional cloud bridge | Clean Apple-ecosystem UI bridging local offline chat with optional cloud APIs | Yes (local mode) |
| **Fullmoon** | Free / MIT Open-source | Minimal curated Apple MLX picker | Distraction-free, open-source native Swift/MLX chat by Mainframe | Yes |
| **Locally AI** | Free (by LM Studio) | Curated Apple MLX + LM Link desktop sync | Native Apple MLX execution plus encrypted remote access to desktop LM Studio rigs | Yes (local models) |
| **PocketPal AI** | Free / Open-source (optional Plus tip) | Manual Hugging Face GGUF search & download | Full developer control over GGUF files, context length, temperature, and on-device benchmarks | Yes |
| **Private LLM** | $4.99 one-time purchase | Curated RAM-sorted model catalog | One-time purchase with Siri & Apple Shortcuts integration and Family Sharing | Yes |

---

## Measure Your Own Device (`iOSMemoryProbe.swift`)

Drop [`iOSMemoryProbe.swift`](./iOSMemoryProbe.swift) into any iOS SwiftUI or UIKit test target to log your device's exact `ProcessInfo.processInfo.physicalMemory` and Apple's `os_proc_available_memory()` headroom, both with and without the `com.apple.developer.kernel.increased-memory-limit` entitlement.

```swift
let report = iOSMemoryProbe.capture()
print(report.markdownRow)
```

---

## Contributing Real Measurements

Pull requests are welcome! To contribute verified device measurements or update an app row:

1. Run `iOSMemoryProbe.capture()` on a freshly rebooted device (noting iOS version and whether `increased-memory-limit` is enabled).
2. Update `devices.json` and the table in `README.md`.
3. Open a PR with your device identifier, iOS version, and `os_proc_available_memory()` reading.

---

## License

Released under the [MIT License](./LICENSE).
