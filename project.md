# Personal Expense Tracker App

## 1. App Architecture

-   Framework: Flutter
-   State Management: Bloc
-   Architecture: Clean Architecture (modular and scalable folder
    structure)
-   Authentication: Firebase (Google Auth)
-   Primary Color: **#7F3DFF**

### Clean Architecture Layers

1.  **Presentation Layer**
    -   UI (Widgets, Screens)
    -   Bloc (State Management)
    -   Theme & Styles
2.  **Domain Layer**
    -   Entities (core business models)
    -   Use Cases (application logic)
    -   Repository Interfaces
3.  **Data Layer**
    -   Repositories (implementations)
    -   Data Sources (local DB, Firebase, APIs)
    -   Models (DTOs, mapping)

------------------------------------------------------------------------

## 2. App Flow & Features

### Onboarding

-   Onboarding screens with slider:
    -   **Screen 1:** "Gain total control of your money"
    -   **Screen 2:** "Become your own money manager and make every cent
        count"
-   Sign Up & Login screens with header.
-   Login with Firebase Google Auth.

### Home Page

-   Displays:
    -   Recent transactions (grouped by date)
    -   Monthly summary (total income, expense, balance)
    -   Spending frequency visualization
-   Floating/Lower button to view **historical transactions**.

### Transactions

-   **Add Expense:**
    -   Add category, description, date, amount.
-   **Add Income:**
    -   Add category, description, date, amount.
-   Transactions update the balance dynamically.

### Profile & Settings

-   Profile page with account details and logout option.
-   Toggle between Light & Dark theme.

------------------------------------------------------------------------

## 3. App UI Requirements

-   Responsive and clean UI
-   Primary Color: **#7F3DFF**
-   Date Picker for selecting transaction dates
-   Categories with icons for each transaction
-   Pie chart for expense distribution

------------------------------------------------------------------------

## 4. App Logic

-   Income and Expense update balance dynamically
-   Transactions grouped by date on home screen
-   Filter transactions by month/year

------------------------------------------------------------------------

## 5. Summary Page

-   Total Income
-   Total Expenses
-   Net Balance
-   Pie chart for expense distribution

------------------------------------------------------------------------

## 6. Project Structure

    lib/
    │
    ├── core/
    │   ├── constants/
    │   ├── theme/
    │   ├── utils/
    │
    ├── features/
    │   ├── auth/
    │   │   ├── data/
    │   │   ├── domain/
    │   │   └── presentation/
    │   │
    │   ├── transactions/
    │   │   ├── data/
    │   │   ├── domain/
    │   │   └── presentation/
    │   │
    │   ├── summary/
    │   │   ├── data/
    │   │   ├── domain/
    │   │   └── presentation/
    │   │
    │   └── profile/
    │       ├── data/
    │       ├── domain/
    │       └── presentation/
    │
    ├── app.dart
    └── main.dart

### Folder Description

-   **core/** → Global constants, theme, styles, helpers, utilities.
-   **features/** → Each module (auth, transactions, summary, profile).
    -   **data/** → Data sources (Firebase, DB), models, repositories.
    -   **domain/** → Business logic: use cases, entities, repository
        contracts.
    -   **presentation/** → UI: screens, widgets, Bloc/Cubit state
        management.
-   **app.dart** → App root widget, theme configuration, route setup.
-   **main.dart** → Entry point of the application.
