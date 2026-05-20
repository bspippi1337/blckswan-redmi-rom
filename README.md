<p align="center"><img src="branding/blckswan-banner.svg" alt="BLCKSWAN Redmi ROM"></p>

[![Build BLCKSWAN ROM Pack](https://github.com/bspippi1337/blckswan-redmi-rom/actions/workflows/build.yml/badge.svg)](https://github.com/bspippi1337/blckswan-redmi-rom/actions/workflows/build.yml)

# BLCKSWAN Redmi ROM

A GitHub-built BLCKSWAN ROM factory for Redmi/HyperOS devices.

Goal:
- Build a flashable BLCKSWAN-branded GSI-based ROM package first.
- Add device-specific builds later when device tree, vendor blobs and kernel sources are known.
- Keep the phone recoverable. No blind flashing. No fake magic.

## Strategy

Phase 1: safe universal package
- GSI base image
- BLCKSWAN overlay
- debloat list
- bootanimation
- wallpaper/icons payload
- flash helper scripts
- checksum manifest

Phase 2: device-specific
- detect codename
- extract vendor blobs
- create device tree
- build LineageOS/AOSP-derived ROM
- sign release builds

## Safety

This repo does not unlock bootloaders, bypass OEM restrictions, or exploit the phone.
You must own the device and accept wipe/brick risk.
