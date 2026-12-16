# Expense Tracker - Project Instructions

These are the permanent project instructions for this repository. Read this file before starting any new development task. Treat this file as the source of truth for project requirements.

## 1. Project Overview
- Project name: Expense Tracker.
- Framework: Flutter.
- Backend: Firebase.
- Authentication: Firebase Authentication.
- Database: Cloud Firestore.
- Language: Dart.
- State management: Provider.

## 2. Project Architecture and Folder Structure

I strictly follow a feature-based folder structure in Flutter.

Each feature must have three separate folders:

- **model:** Contains data-related files, including models, entities, and data structures.
- **controller:** Contains business logic, state management, and feature-related operations.
- **view:** Contains UI-related files, including screens and feature-specific widgets.

Additionally, maintain one **common** folder for shared files and components used across multiple features.

Follow this folder structure:

```
expense_tracker/
│
├── AGENTS.md
├── PROJECT_STATUS.md
│
├── lib/
│   ├── main.dart
│   ├── firebase_options.dart
│   │
│   ├── features/
│   │   │
│   │   ├── auth/
│   │   │   ├── model/
│   │   │   ├── controller/
│   │   │   └── view/
│   │   │
│   │   ├── dashboard/
│   │   │   ├── model/
│   │   │   ├── controller/
│   │   │   └── view/
│   │   │
│   │   ├── expense/
│   │   │   ├── model/
│   │   │   ├── controller/
│   │   │   └── view/
│   │   │
│   │   ├── history/
│   │   │   ├── model/
│   │   │   ├── controller/
│   │   │   └── view/
│   │   │
│   │   └── settings/
│   │       ├── model/
│   │       ├── controller/
│   │       └── view/
│   │
│   └── common/
│       ├── widgets/
│       ├── services/
│       ├── utils/
│       ├── constants/
│       ├── theme/
│       └── providers/
│
└── pubspec.yaml
```

**Architecture rules:**
- Always organize code by feature, not by technical layer across the entire application.
- Every feature must maintain its own model, controller, and view separation.
- Keep feature-specific widgets inside their respective feature's view folder.
- Put reusable widgets used by multiple features inside `common/widgets`.
- Put shared Firebase services and other application-wide services inside `common/services`.
- Put application-wide constants inside `common/constants`.
- Put shared theme configurations inside `common/theme`.
- Put shared utilities inside `common/utils`.
- Keep shared providers inside `common/providers` when appropriate.
- Do not create unnecessary folders or files.
- Do not place feature-specific business logic inside the common folder.
- Avoid duplicating code between features.
- Maintain clear separation of responsibilities.

## 3. Application Screens

### A. Authentication

**Sign In Screen**
- Email field.
- Password field.
- Sign In button.
- Authenticate users using Firebase Authentication.

**Sign Up Screen**
- Username field.
- Email field.
- Password field.
- Sign Up button.
- Register users using Firebase Authentication.
- Save additional user information, including username, in Cloud Firestore.

### B. Dashboard / Home Screen
- Display an overview of total expenses.
- Provide expense filtering options:
  - Category
  - Weekly
  - Monthly
  - Yearly
- Display recently added expenses.
- Use bottom navigation with four sections:
  - Home
  - Add
  - History
  - Settings

### C. Add Expense Screen
- Title field.
- Category selection.
- Amount field.
- Add button.
- Save expense information to Cloud Firestore.
- Associate each expense with the authenticated user's UID.

### D. History Screen
- Display previously added expenses.
- Retrieve expenses from Cloud Firestore.
- Display relevant expense information.
- Allow users to view their expense history.

### E. Settings Screen
- Profile management.
- Theme selection (light/dark).
- Add custom expense categories.
- Logout functionality.

## 4. Firebase Requirements
- Use Firebase Authentication for user registration and login.
- Use Cloud Firestore for storing user profiles, expenses, and custom categories.
- Each user's expenses must be associated with their Firebase Authentication UID.
- Users must only be able to access their own expense data.
- Implement appropriate Firestore security rules.
- Maintain authentication state between application launches.

## 5. State Management
- Use Provider for state management.
- Keep feature-specific providers/controllers inside their respective feature's controller folder.
- Use ChangeNotifier where appropriate.
- Do not put business logic inside UI widgets.
- UI should listen to controller state and update accordingly.
- Keep shared application-level state in common/providers when appropriate.

## 6. Development Guidelines
- Follow clean and maintainable Flutter architecture.
- Use reusable widgets wherever appropriate.
- Separate UI, business logic, and data models.
- Use proper form validation.
- Handle Firebase errors and loading states.
- Use appropriate navigation practices.
- Write readable, beginner-friendly, well-structured Dart code.
- Avoid unnecessary dependencies.
- Follow consistent naming conventions.

## 7. UI/UX Requirements
- Follow the attached wireframe as the primary layout reference.
- Create a modern, clean, minimal expense-tracking interface.
- Make the application responsive.
- Maintain consistent colors, typography, spacing, and component styles.
- Use this color combination across the whole app:
  - `#4A4A4A` (dark gray)
  - `#CBCBCB` (light gray)
  - `#FFFFE3` (soft cream)
  - `#6D8196` (blue-gray)
- Improve the visual appearance of the hand-drawn wireframe without changing its core functionality or navigation.

## 8. Development Workflow
- Work incrementally, one feature at a time.
- Explain important implementation decisions.
- Do not modify unrelated files unnecessarily.
- Before adding a new dependency, check whether an existing dependency can achieve the same functionality.
- Verify that existing functionality continues working when adding new features.
- Maintain the feature-based folder structure throughout development.
- Update `PROJECT_STATUS.md` as features are completed.
- Record completed features, pending features, Firebase configuration, and known issues in `PROJECT_STATUS.md`.

## 9. Important Persistent Instructions
- Always read `AGENTS.md` before starting a new development task.
- Treat `AGENTS.md` as the source of truth for this project's requirements.
- Read `PROJECT_STATUS.md` to understand the current development progress.
- Follow the established feature-based folder structure for every new feature.
- Remember the existing folder structure, architecture, Firebase configuration, and completed features as development progresses.
- Do not recreate existing functionality unnecessarily.
- If a requirement is unclear, ask me before making major architectural decisions.

## Wireframe Reference
- The hand-drawn wireframe provided by the user is the primary design reference for layout and navigation.
- When implementing UI, preserve the core functionality and navigation shown in the wireframe while improving visual polish.
