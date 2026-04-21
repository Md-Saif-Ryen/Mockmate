# 🚀 MockMate — Your Offline Interview Partner

> Practice smarter. Improve faster. Crack interviews confidently.

---

## 🧠 Overview

**MockMate** is an offline-first interview simulator built with Flutter, designed to help developers and job seekers practice real-world interviews anytime, anywhere — without needing an internet connection.

It provides a structured interview environment where users can select roles, answer curated questions, and receive instant feedback powered by a custom rule-based evaluation engine.

---

## ✨ Features

- 🎯 Role-Based Interview Practice (Flutter, Backend, HR)
- ⚡ Offline Evaluation Engine (No API required)
- 📊 Smart Scoring System (0–100)
- 🧾 Instant Feedback on Answers
- 📉 Weak Area Detection
- ⏱️ Timer-Based Interview Simulation
- 📁 Local Storage using Hive
- 🎤 Voice Input (Planned)

---

## 🏗️ Architecture

```bash
Presentation (UI)
   ↓
ViewModel (State Management)
   ↓
Domain (UseCases + Evaluation Engine)
   ↓
Data (Repository)
   ↓
Local Storage (Hive)
```

---

## 🛠️ Tech Stack

- Flutter (Dart)
- Hive (Local Database)
- Riverpod (State Management)
- Clean Architecture + MVVM

---

## ⚙️ Core Engine

MockMate uses a custom-built evaluation engine that analyzes answers based on:

- Keyword matching
- Answer length
- Logical structure (e.g., "because", examples)
- Repetition detection

➡️ Generates score + feedback instantly (offline)

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK installed
- Android Studio / VS Code
- Dart installed

### Installation

```bash
git clone https://github.com/your-username/mockmate.git
cd mockmate

flutter pub get
flutter run
```

---

## 📂 Project Structure

```bash
lib/
├── core/
├── data/
├── domain/
├── presentation/
└── main.dart
```

---

## 🎯 Use Cases

- Students preparing for placements
- Developers practicing interviews
- Improving communication & answer structuring

---

## 💡 Why MockMate?

- 100% Offline (No API dependency)
- Fast & lightweight
- Smart evaluation system
- Real-world architecture
- Focused on improvement

---

## 🔮 Future Enhancements

- AI-based answer suggestions
- Advanced analytics dashboard
- Resume-based questions
- Multi-language support

---

## 🤝 Contributing

Contributions are welcome!  
Fork the repo and submit a pull request.

---

## 📜 License

MIT License

---

## ⭐ Support

If you like this project, give it a star ⭐

---

**Built to help you crack interviews with confidence 💯**