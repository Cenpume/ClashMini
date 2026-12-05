# Clash Mini — iOS 6 / iPod touch 4 starter

This is the **first source scaffold**, not a finished proxy client and not a tested IPA.

## Target
- Device: iPod touch 4 (iPod4,1), iOS 6.1.6
- CPU: 32-bit ARMv7
- Language/UI: Objective-C + UIKit
- Deployment target: iOS 6.0
- Modules: Nodes, Config, Status, Settings, Logs
- Network design: local-core interface; protocol adapters are intentionally stubs

## Important build constraint
Modern Apple toolchains dropped 32-bit iOS support. Theos documents that ARMv7 binaries for iOS 5/6 need an older toolchain with `ld-classic`; Xcode 27+ can produce binaries that crash on iOS 5/6, and Theos recommends Xcode 26.6 or earlier for 32-bit deployment.

Official reference: https://theos.dev/docs/32-bit-deployment

This repository therefore includes a **toolchain probe workflow**, not a false promise that `macos-latest` will produce a working IPA. A successful build must prove all of the following:
1. The selected SDK/compiler can compile for `armv7`.
2. The linker uses the classic linker behavior required by iOS 6.
3. The resulting Mach-O contains `armv7`.
4. The app launches on the physical iPod touch 4 running 6.1.6.

## Project status
- [x] Objective-C/UIKit app skeleton
- [x] Five tab entry points
- [x] Local log store
- [x] Config text editor/save scaffold
- [x] Core interface boundary
- [ ] Real YAML parser and validation
- [ ] Actual protocol implementations
- [ ] Local listener / traffic forwarding
- [ ] Real device build and runtime validation
- [x] IPA packaging script (requires a successful app build)
- [ ] IPA packaging and install test

## Build-system decision
The first build step is a **toolchain capability check**. Do not change the deployment target to a modern iOS version just to make CI green; that would defeat the iPod touch 4 target.

Theos documentation:
- https://theos.dev/docs/
- https://theos.dev/docs/installation
- https://theos.dev/docs/32-bit-deployment

## Security and privacy
Do not commit real proxy credentials, subscription URLs, private keys, or personal configuration files. Use placeholders in examples.

## IPA packaging
After a successful Theos app build, run:

```sh
bash scripts/package-ipa.sh
```

The script packages `.theos/obj/ClashMini.app` into `build/ClashMini-iOS6-ARMv7.ipa`.
Ad-hoc signing in this script is only a packaging placeholder; it is not a
development distribution certificate and does not prove the IPA will install.
A jailbroken iOS 6 device's installation path must be verified on the actual
device after the app has a valid ARMv7 build.
