# crocobet

Flutter CrocoBet experimental app showcasing a clean, layered architecture (Domain/Data/Presentation), dependency injection via `GetIt`, and mock-auth with live sports odds simulation.

## What the app does
- Presents a live sports odds dashboard fed by a simulated updates stream.
- Demonstrates DI, state management, and layered separation for testability.
- Supports biometric auth: Face ID and Touch ID (fingerprint) where available.
- Caches user sessions and biometric preference locally for quick re-entry.
- Ships with mock data/credentials so it runs fully offline for demos.

## Architecture & decisions
- **Layered:** Domain (entities/use-cases), Data (data sources/repositories), Presentation (cubits/view models/widgets) to isolate concerns and keep modules small and testable.
- **State management:** Cubits (`flutter_bloc`) manage screen state; ViewModels own controllers/scroll coordination where needed.
- **DI:** GetIt wires dependencies so mocks or new data sources can be swapped with minimal surface changes.
- **Mocked data:** Assets + mock loaders power odds/auth flows, enabling quick demos without a backend.
- **Biometrics:** Uses `local_auth`; gracefully falls back when unavailable and persists the user’s biometric preference.

## Trade-offs
- Live updates are simulated (randomized odds) to avoid backend complexity; not production-accurate pricing.
- Token handling uses a fake token written to secure storage; replace with a real identity provider for production.
- Kept Cubit-based state instead of heavier solutions to favor clarity in this experimental app.

## Assumptions
- Demo credentials come from `AppConfig`; environment config is present at build time.
- Devices may lack biometrics; flows must handle both cases without crashing.
- Network is not required for the demo (all data local); real APIs would replace mock loaders later.

## Auth flow
- On startup (`sl<AuthCubit>()..initialize()` in `app.dart`):
  - Checks device biometric support (`canUseBiometrics`).
  - Loads biometric preference (`biometricPreferenceEnabled`) from local storage.
  - Loads any saved session (token + user).
    - If biometrics are supported and enabled, state goes to `biometricLock` and triggers `loginWithBiometrics()` for a biometric unlock.
    - If biometrics are disabled, the saved user is restored without the lock.
- `AuthState` exposes the flags so UI can show/hide biometric prompts.
- Users can toggle biometrics from the dashboard menu; sessions and users are cached in local storage.
# croco_assignment
