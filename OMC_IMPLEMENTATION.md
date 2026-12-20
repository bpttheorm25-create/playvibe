# PlayVibe OMC Implementation

Modify the EXISTING PlayVibe Flutter app and Node.js backend.
Do not create a separate demo app.

GitHub:
https://github.com/bpttheorm25-create/playvibe

Frontend:
flutter_app/lib/main.dart

Backend:
backend/server.js

## OMC MODE SCREEN
Create a WePlay-inspired Oh My Card mode-selection screen matching my reference screenshots.

Include:
- Classic Junior
- Classic Medium
- Classic Senior
- Entry fee selection
- Player count
- Coin balance
- Match entry and result screen

Exclude Fun Senior.

## ENTRY FEE
- Deduct entry Coins from the existing wallet.
- Check sufficient balance before joining.
- Prevent duplicate deductions.
- Validate all wallet changes on the backend.
- Preserve existing Rose gifting and wallet features.

## WINNING CAP RULES

Entry 10 Coins:
Maximum winning amount = Available Coins - 3

Entry 100 Coins:
Maximum winning amount = Available Coins - 10

Entry fee must be deducted separately.

Examples:
Player has 300 Coins, enters 10 OMC:
Maximum winning cap = 297 Coins.

Player has 500 Coins, enters 100 OMC:
Maximum winning cap = 490 Coins.

Do not replace these rules with a generic prize-pool formula.

## GAME UI
Create a playable UNO-style card game:
- Four players
- Player avatars
- Card counts
- Colored number cards
- Reverse
- Skip
- Draw Two
- Wild
- Turn timer
- Draw and play buttons
- UNO declaration
- Winner screen
- Match history

## BACKEND
Implement:
- OMC modes API
- Match creation
- Join match
- Entry fee deduction
- Game state
- Winner calculation
- Reward crediting
- Match history

Use server-side wallet validation.
Prevent negative balances and duplicate payouts.

## PRESERVE
Keep existing:
- Home
- Rooms
- Games
- Wallet
- Profile
- Family
- Rose gifting
- Coin persistence
- Gift history

## BUILD
Update GitHub Actions if needed.
Make the project compile.
Do not claim multiplayer is real unless server synchronization is implemented.
Do not claim payment integration exists unless implemented.

After changes:
1. Run available backend tests.
2. Check Flutter project structure.
3. Commit and push changes to main.
4. Let GitHub Actions build the APK.
