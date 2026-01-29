# myapp

A new Flutter project.

## Getting Started

--

A simple **Flutter Task Management application** demonstrating authentication flow and task CRUD operations using **Bloc state management** and **Hive local database**.

---

## 🔗 Git Repository

👉 **Repository Link:**
`https://github.com/Raji48/LoginAndCRUDTask.git`

---

## 🛠️ Setup Instructions

### 1️⃣ Prerequisites

* Flutter SDK installed
* Android Studio / VS Code
* Android Emulator or real device

### 2️⃣ Clone the Repository

```bash
git clone <https://github.com/Raji48/LoginAndCRUDTask.git>
```

### 3️⃣ Install Dependencies

```bash
flutter pub get
```

### 4️⃣ Generate Hive Adapter

```bash
dart run build_runner build --delete-conflicting-outputs
```

### 5️⃣ Run the App

```bash
flutter run
```

---

## 🧪 Flutter Version Used

```text
Flutter: 3.x.x
Dart: 3.x.x
```


---

## ✨ Features Implemented

### 🔐 Authentication 

* Login screen with:

  * Email input
  * Password input (obscured)
  * Loading indicator
* Back navigation disabled on auth screen
* Navigation to Home screen on success
* Error feedback on failure

### 📝 Task Management

* View list of tasks
* Create new task
* Edit existing task
* Delete task
* Task fields:

  * Title (required)
  * Description
  * Status (Pending / Completed)
* Empty state UI when no tasks exist
* Floating Action Button to add tasks

---

## 🧠 State Management Choice

### ✅ **Bloc (flutter_bloc)**

* Clear separation of UI and business logic
* Predictable state flow
* Scalable for large apps
* Industry-standard for production Flutter apps
* Easy to test and maintain

---

## 💾 Persistence Choice

### ✅ **Hive Database**

* Lightweight & fast
* No native platform setup
* Perfect for offline/local storage
* Strongly typed with adapters
* Easy integration with Bloc

> Hive is ideal for local CRUD operations without backend dependency.

---

## 🏗️ Project Architecture

### Feature-Based Structure

```
lib/
 ├── feature/
 │   ├── auth/
 │   │   ├── bloc/
 │   │   └── presentation/
 │   └── home/
 │       ├── bloc/
 │       ├── data/
 │       │   ├── model/
 │       │   └── repository/
 │       └── presentation/
 ├── main.dart
```

**Benefits:**

* Scalable
* Maintainable
* Easy to add new features
* Clear ownership per feature





