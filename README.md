# 🎵 Spotify Clone - Full-Stack Music Streaming Application

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white) 
![Riverpod](https://img.shields.io/badge/Riverpod-%2302569B.svg?style=for-the-badge&logo=riverpod&logoColor=white)
![Dart](https://img.shields.io/badge/dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)

A high-performance, feature-rich music streaming application built with **Flutter** and **Riverpod**. This project demonstrates a production-grade mobile architecture, featuring seamless audio playback, background execution, and local data persistence.

---

## 🚀 Key Features

### 🔐 Secure Authentication
- **User Onboarding**: Fluid signup and login flows.
- **Session Management**: Persistent user sessions using `SharedPreferences`.
- **Form Validation**: Robust client-side validation for secure user input.

### 🎧 Premium Music Experience
- **High-Fidelity Playback**: Powered by `just_audio` for low-latency streaming.
- **Background Support**: Continued playback with notification controls via `just_audio_background`.
- **Waveform Visualization**: Interactive audio waveforms for a modern aesthetic.

### 📚 Personal Library & Discovery
- **Song Discovery**: Browse and stream a vast catalog of tracks.
- **User Library**: Save and manage personal collections.
- **Song Upload**: Integrated feature for users to contribute their own music.

### 💾 Performance & Persistence
- **Offline Capabilities**: Local caching and "Recently Played" tracking using **Hive** (NoSQL).
- **Graceful Error Handling**: Comprehensive failure handling using functional programming patterns (`fpdart`).
- **State Optimization**: Efficient state management with **Riverpod Generators**.

---

## 🛠 Tech Stack

| Component | Technology |
|---|---|
| **Frontend Framework** | Flutter |
| **State Management** | Riverpod 2.0 (Generator pattern) |
| **Local Database** | Hive |
| **Networking** | HTTP |
| **Audio Engine** | Just Audio |
| **Functional Programming** | fpdart |
| **UI Enhancements** | Flex Color Picker, Audio Waveforms |

---

## 🏗 Architecture

The project follows a **Feature-First Clean Architecture**, ensuring scalability and maintainability:

- **`core/`**: Shared components, themes, constants, and global providers.
- **`features/`**: Modularized features containing their own:
  - **View**: UI components and pages.
  - **ViewModel**: State management logic and business rules.
  - **Repositories**: Data abstraction layer for API and local storage.
  - **Models**: Data structures and JSON serialization.

---

## ⚙️ Development Setup

### Prerequisites
- Flutter SDK (version ^3.5.3)
- Android Studio / VS Code
- Active internet connection for streaming

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/Mahmoud-Alawady/flutter-spotify-clone.git
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code (Riverpod/Models)**
   ```bash
   dart run build_runner build -d
   ```

4. **Run the application**
   ```bash
   flutter run
   ```
