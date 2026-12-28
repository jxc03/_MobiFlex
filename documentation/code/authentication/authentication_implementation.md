# MobiFlex Authentication

## What I implemented

Users can now choose **Continue without account**, **Create account** or **Log in** on the welcome screen.

- **Guest access (AUTH-01):** Firebase signs the user in anonymously. The welcome buttons are disabled while the request runs. If it fails, the user sees a message and can retry.
- **Email accounts:** Registration checks the email, password length and matching passwords. Both forms support password visibility, keyboard navigation and loading feedback. Users can request a password reset link without the app revealing whether the email is registered.
- **Sessions:** A valid session takes the user back to Home. Signing out returns them to Welcome.

## How the code works

Paths are relative to `mobiflex_application/lib/`.

| File | Responsibility |
| --- | --- |
| `main.dart` | Initialises Firebase and opens `AuthGate`. |
| `screens/auth_gate.dart` | Listens for session changes and shows Welcome or Home. |
| `screens/welcome_screen.dart` | Handles the three choices and prevents repeated guest requests. |
| `auth/guest_auth.dart` | Calls Firebase's `signInAnonymously()`. |
| `screens/login_screen.dart` | Validates input and signs in an existing user. |
| `screens/register_screen.dart` | Creates an email and password account. |
| `screens/reset_password_screen.dart` | Requests a reset link. |
| `screens/home_screen.dart` | Displays Home and handles logout. |

## What I learned

Login and Register open above `AuthGate`. After success, `Navigator.popUntil()` closes the forms so Home is visible, even when someone opened Register from Login. Guest sign-in happens directly on Welcome, so no extra navigation is needed.

Firebase manages credentials and sessions. A guest's user ID identifies them, but saving progress still requires a database and access rules.

## Verification

- **Chrome:** I reached Home as a guest and checked the back buttons on Login and Register.
- **Flutter:** Analysis reported no issues. Five widget tests passed: password visibility, empty login fields, welcome options, and navigation to Login and Register and back.
- **Still to check:** Duplicate taps, retry after a failed guest request, and an integration test from guest sign-in to Home. Check that a guest can complete a session once that feature is available.

## Next update

**AUTH-03 — Upgrade a guest account.** Link email and password credentials to the existing guest. Keep the same user ID on success and keep the guest signed in if the upgrade fails.

See the [user stories](authentication_user_stories.md) for the remaining account operations and the [authentication plan](authentication_planning.md) for the implementation and testing approach.
