# El-Safy (الصافى) — Manual Account Deletion Runbook (No Cloud Functions)

When a user submits an account deletion request (in-app via `deletion_requests/{uid}` or via the public web form):

## 1. Remove Firebase Authentication User
1. Open **Firebase Console → Authentication → Users**.
2. Search by the user's email or `uid` and click **Delete account**.

## 2. Clean or Anonymize Firestore Data
Replace `<UID>` with the user's Firebase UID:

1. **`users/<UID>`**: Delete the document.
2. **`practices`**: Query `traineeId == <UID>` (or `trainerId == <UID>` if staff) → delete all matching documents.
3. **`upgrade_requests`**: Query `traineeId == <UID>` → delete all matching documents.
4. **`attendance` (critical — document IDs are `<UID>_<yyyy-MM-dd>`)**:
   - If deleting completely: delete all documents where `traineeId == <UID>`.
   - If retaining anonymized attendance statistics: for each document where `traineeId == <UID>`, **create a new document with a random auto-ID** (e.g., `anon_<random>`) copying only non-PII fields (`dateKey`, `level`, `status`, `checkInAt`, `checkOutAt`, `checkInMethod`, `checkOutMethod`) with `traineeId: "deleted"` and `traineeName: "Deleted Member"`, then **delete the original `<UID>_<yyyy-MM-dd>` document**.
5. **`level_changes`**: Query `traineeId == <UID>` → either delete or strip `traineeId` / `traineeName` (replace with `"deleted"`).
6. **`subscriptions`**: If retained for accounting/tax compliance, replace `traineeId` with `"deleted"` and `traineeName` with `"Deleted Member"`; otherwise delete.
7. **`notifications`**:
   - Delete any direct-user notifications where `targetUserId == <UID>` or `audienceKeys` contains `user_<UID>`.
   - Remove `<UID>` from `readBy` and `user_<UID>` from `audienceKeys` on any shared notifications.
8. **`deletion_requests/<UID>`**:
   - In the app (Admin → Profile & Settings → Account deletion requests), tap **Mark completed** (or update `status = "completed"` in Firestore), or delete the request document once verified.
