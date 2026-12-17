<div align="center">

# Counter Viewer

**IoT telemetry visualization · Flutter prototype**

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=flat-square&logo=firebase&logoColor=black)

</div>

## Overview

A mobile application prototype exploring event counters and live telemetry visualization. The portfolio version uses simulated local events by default; it does not connect to Firebase or control physical equipment.

## Demo

- Simulate events and inspect the current count.
- Pause and resume the simulation.
- Reset the local count and event history.
- Review timestamped simulated events.

## Architecture

```mermaid
flowchart LR
  Event[Simulated event] --> State[Local widget state]
  State --> Counter[Counter display]
  State --> History[Event history]
```

The historical implementation in Git used Flutter widgets and Firebase Realtime Database listeners. This branch deliberately isolates the portfolio demo from external services and hardware.

## Run locally

Install a Flutter SDK compatible with the Dart constraints in pubspec.yaml, then run:

```bash
flutter pub get
flutter run
flutter test
```

The widget test covers simulated counting, pause/resume and reset. Test execution has not yet been verified for this change.

## Status

Experimental prototype. No live database or equipment access is required for the portfolio demo. Historical configuration and cloud access rules must be reviewed separately before any real integration. Do not connect the prototype to operational systems.

**Julio César Aguilera** · [GitHub](https://github.com/jouledev99)
