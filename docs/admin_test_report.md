# Admin Role End-to-End Test Report

**Date**: 2027-01-01  
**Target Environment**: Android Emulator (`emulator-5554`, attached) + Firebase Emulator (`auth:9099`, `firestore:8080`, project `elsafy-72eef`)  
**Status**: **Partially Tested — 48 Unit/Widget Tests Passed, 0 Failed; Live Emulator E2E & Rules Tests Not Tested**

---

## Summary

| Suite | Passed | Failed | Not Tested | Blocker / Notes |
|---|---:|---:|---:|---|
| Flutter Unit & Widget Tests (`flutter test --no-pub --suppress-analytics`) | 48 | 0 | 0 | All 48 unit & widget tests passed (including `role_guard_test.dart`, `screen_protection_service_test.dart`, `attendance_view_model_test.dart`, `auth_view_model_test.dart`, `phase7_admin_finance_test.dart`, `utility_usage_test.dart`, `discounts_view_model_test.dart`, `notifications_view_model_test.dart`, `practices_view_model_test.dart`, `subscriptions_view_model_test.dart`, `upgrade_request_view_model_test.dart`, `trainers_management_view_model_test.dart`, and `widget_test.dart`). |
| Live App E2E on Android Emulator (Auth, Dashboard, Trainers, Subscriptions, Live Floor, Notifications, Discounts, Expenses, Maintenance, Settings) | 0 | 0 | 10 | `firebase-tools` (`16.0.0`) refused to start the Firebase Emulator: `Error: firebase-tools no longer supports Java version before 25. Please install a JDK at version 25 or above to get a compatible runtime.` Highest JDK found on machine: `C:\Program Files\Java\jdk-21` (also `jdk-17`, `jdk-18`). Per policy, production Firebase was not used. |
| Firestore Security Rules (`test/firestore_rules/rules_test.mjs`) | 0 | 0 | 1 | Same blocker: `firebase emulators:exec --only firestore "node test/firestore_rules/rules_test.mjs"` exited with code `1` requiring JDK 25+. |

---

## Detailed Test Matrix

| ID | Screen / Area | Test | Steps | Expected | Actual | Result | Severity | Screenshot |
|---|---|---|---|---|---|---|---|---|
| ADM-01 | Login / Auth | Admin login, logout, wrong password, deactivated account, app restart | Run app with `USE_FIREBASE_EMULATOR=true` on `emulator-5554` and exercise login states | Auth state transitions and role guard to `/admin/dashboard` | Blocked: Firebase Emulator requires JDK 25+ | **Not tested** | Blocker | — |
| ADM-02 | Admin Dashboard | Revenue, expenses, net, charts, live counts, utility usage vs manual totals | Seed test subscriptions, expenses, attendance in emulator and compare | All totals, charts, and utility readings match seeded data | Blocked: Firebase Emulator requires JDK 25+ | **Not tested** | Blocker | — |
| ADM-03 | Trainers Management | Create trainer, duplicate email, invalid input, deactivate, admin stays signed in | Create trainer via secondary `FirebaseApp` and test edge cases | Admin stays logged in; duplicate/invalid rejected; deactivate blocks login | Blocked: Firebase Emulator requires JDK 25+ | **Not tested** | Blocker | — |
| ADM-04 | Trainees & Subscriptions | New, renewal, level change, discounts, upgrade requests | Create/renew VIP & Regular subscriptions and test discounts/upgrades | Pricing, discount, and level changes saved accurately | Blocked: Firebase Emulator requires JDK 25+ | **Not tested** | Blocker | — |
| ADM-05 | Live Floor & Attendance | Check-in, end session, auto-close, exit QR, attendance report | Check in trainees, test exit QR rotation, end session, and report | Live counts update in real time; auto-close & report accurate | Blocked: Firebase Emulator requires JDK 25+ | **Not tested** | Blocker | — |
| ADM-06 | Notifications | Send to each audience (`all`, `trainers`, `trainees`, `vip`, `regular`, `user`) | Send messages and check delivery per role | Only targeted recipients receive each notification | Blocked: Firebase Emulator requires JDK 25+ | **Not tested** | Blocker | — |
| ADM-07 | Discounts | Add, toggle, edit/bad input (dates, negative/zero/% > 100) | Exercise discount form and list | Validations block bad input; active discounts apply | Blocked: Firebase Emulator requires JDK 25+ | **Not tested** | Blocker | — |
| ADM-08 | Expenses (Finance) | Add, edit, kWh & m³ readings, bad input | Add electricity/water/other expenses and edit them | Saved with readings; Dashboard Utility Usage updates live | Blocked: Firebase Emulator requires JDK 25+ | **Not tested** | Blocker | — |
| ADM-09 | Equipment & Maintenance | Add equipment, log maintenance, status updates, bad input | Add equipment and service logs | Equipment status and logs persist; cost reflects in Finance | Blocked: Firebase Emulator requires JDK 25+ | **Not tested** | Blocker | — |
| ADM-10 | Settings & Deletion | Language (EN/AR RTL), theme (System/Light/Dark), max session minutes, deletion requests | Toggle settings and manage deletion requests | Preferences persist; RTL/theme apply cleanly | Blocked: Firebase Emulator requires JDK 25+ | **Not tested** | Blocker | — |
| ADM-11 | Security Rules | Verify trainers & trainees cannot perform admin actions | `firebase emulators:exec --only firestore "node test/firestore_rules/rules_test.mjs"` | All rules assertions pass | Blocked: `firebase-tools 16.0.0` requires JDK 25+ | **Not tested** | Blocker | — |

---

## Bugs / Findings

No new runtime bugs could be observed because execution was blocked by the environment:

1. **[Blocker] Firebase Emulator cannot start with installed JDKs (`17`, `18`, `21`)**  
   - **Observed Output**: `Error: firebase-tools no longer supports Java version before 25. Please install a JDK at version 25 or above to get a compatible runtime.`  
   - **Installed CLI**: `firebase-tools` `16.0.0`.  
   - **Installed JDKs**: `C:\Program Files\Java\jdk-17`, `C:\Program Files\Java\jdk-18`, `C:\Program Files\Java\jdk-21`.  
   - **To Unblock**: Install JDK 25+ (or downgrade `firebase-tools` to a version supporting JDK 21) so the Firestore & Auth Emulators can run locally without touching production data.
