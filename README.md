# 💸 Expense Tracker: Flutter

A clean, modern expense tracker built with Flutter and Material 3. Track spending by category, see where your money goes in an interactive donut chart, keep each category inside its monthly budget, and swipe to delete with undo.

> Portfolio project. Runs on mock data, and the repository layer is ready to swap in SQLite, Firebase or a REST API.

## Screenshots

| Home | Transactions | Swipe to delete | Budgets | Add expense |
|:---:|:---:|:---:|:---:|:---:|
| <img src="screenshots/home.png" width="180"/> | <img src="screenshots/transactions.png" width="180"/> | <img src="screenshots/swipe.png" width="180"/> | <img src="screenshots/budgets.png" width="180"/> | <img src="screenshots/add_expense.png" width="180"/> |

## Features

- **Dashboard**: gradient balance card with this month's spending and overall budget usage.
- **Donut chart**: spending per category with `fl_chart`. Tap a slice to see its amount in the centre.
- **Transactions**: grouped by day (Today, Yesterday, date), filterable by category chips.
- **Swipe to delete**: `Dismissible` tiles with an Undo snackbar that restores the item in place.
- **Monthly budgets**: animated progress bars per category that turn amber near the limit and red when over. Tap a category to edit its budget.
- **Add expense**: bottom sheet with validation, amount input, category picker and date picker.
- **Light and dark themes**: Material 3 colour scheme generated from a single seed colour.

## Tech stack

| | |
|---|---|
| Framework | Flutter (Material 3) |
| State management | `provider` + `ChangeNotifier` |
| Charts | `fl_chart` |
| Formatting | `intl` |
| IDs | `uuid` |

## Architecture

```
lib/
├── main.dart                 # App entry, provides ExpenseStore
├── app.dart                  # MaterialApp, themes, bottom-nav shell
├── core/                     # Theme tokens, money/date formatters
├── data/                     # Models (Expense, ExpenseCategory) + repository
│   └── expense_repository.dart   # Abstract repo + MockExpenseRepository
├── state/
│   └── expense_store.dart    # Totals, category breakdown, add/remove/undo, budgets
├── features/
│   ├── home/                 # Dashboard
│   ├── transactions/         # List, filters, swipe to delete
│   ├── budgets/              # Budget progress and editing
│   └── add_expense/          # Add expense bottom sheet
└── widgets/                  # Reusable UI: donut chart, tiles, progress bars
```

The UI only talks to `ExpenseStore`, and the store only talks to the `ExpenseRepository` interface, so swapping the mock data for real persistence is a one-class change.

## Getting started

```bash
git clone https://github.com/Zunairshaikh19/flutter-expense-tracker.git
cd flutter-expense-tracker
flutter pub get
flutter run
```

## Tests

```bash
flutter test
```

Covers store logic (totals, remove and restore) and widget flows: navigation, adding an expense through the bottom sheet, and swipe to delete with undo.

## Roadmap

- Local persistence with SQLite or Hive
- Monthly history and trend line chart
- Recurring expenses and reminders
- CSV export

---

Made by **Zunair Shaikh** with Flutter 💙
