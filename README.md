# ChronicCare Mobile Application 🩺

**ChronicCare** is a cross-platform mobile application designed to support people living with chronic conditions through health monitoring, nutrition management, medical appointments, and community engagement.

Developed as a **group project** using **FlutterFlow and Flutter**, the application brings together patients and healthcare professionals in one digital environment, making everyday health management more accessible and organized.

---

## ✨ Features

### 🏥 Health Monitoring
- Record and manage personal health information.
- Track health states over time.
- Maintain an organized history of health records.

### 🥗 Nutrition Management
- Browse a library of recipes.
- Add and manage recipes.
- Access nutrition-related content to support healthier habits.

### 📅 Appointments & Consultations
- Browse available appointments.
- Manage medical and psychology appointments.
- View scheduled consultations and appointment details.

### 🎉 Events
- Explore health-related events.
- View event information and details.

### 🔐 Authentication
- User authentication.
- Firebase integration.
- Google Sign-In support.

---

## 📱 Application Screenshots

### Authentication & Home

| Authentication | Home |
|:---:|:---:|
| <img src="docs/images/authentication.png" width="220"> | <img src="docs/images/home.png" width="220"> |

### Health Monitoring

| Health States | Add Health State |
|:---:|:---:|
| <img src="docs/images/health-state.png" width="220"> | <img src="docs/images/add-health-state.png" width="220"> |

### Nutrition

| Recipe Library | Add Recipe |
|:---:|:---:|
| <img src="docs/images/recipe-library.png" width="220"> | <img src="docs/images/add-recipe.png" width="220"> |

### Appointments & Consultations

| Appointments | Psychology Appointments |
|:---:|:---:|
| <img src="docs/images/appointments.png" width="220"> | <img src="docs/images/psychology-appointments.png" width="220"> |

| My Consultations | Event Details |
|:---:|:---:|
| <img src="docs/images/my-consultations.png" width="220"> | <img src="docs/images/event-details.png" width="220"> |

---

## 🛠️ Tech Stack

| Technology | Purpose |
|---|---|
| Flutter | Cross-platform application development |
| Dart | Programming language |
| FlutterFlow | UI development and application generation |
| Firebase Authentication | User authentication |
| Cloud Firestore | Cloud database |
| Google Sign-In | Authentication provider |
| Provider | State management |
| GoRouter | Navigation and routing |

---

## 📂 Project Structure

```text
chronic_care/
├── android/              # Android platform configuration
├── ios/                  # iOS platform configuration
├── web/                  # Web platform configuration
├── assets/               # Images, fonts, videos and other assets
├── docs/
│   └── images/           # Application screenshots
├── lib/
│   ├── auth/              # Authentication
│   ├── backend/           # Backend services and API integrations
│   ├── homepage/          # Home screen
│   ├── m_s/               # Health monitoring
│   ├── nutrition/         # Nutrition features
│   ├── pages/
│   │   └── evenement/    # Events
│   └── rdv/               # Appointments
├── test/                  # Tests
├── pubspec.yaml           # Dependencies and project configuration
└── README.md
```

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (compatible with Dart SDK 3.x)
- Android Studio or Visual Studio Code
- An Android emulator, iOS simulator, or physical device

### Installation

1. Clone the repository:

```bash
git clone https://github.com/ghassenbhs27/ChronicCare-FlutterFlow.git
```

2. Navigate to the project directory:

```bash
cd ChronicCare-FlutterFlow
```

3. Install dependencies:

```bash
flutter pub get
```

4. Configure your own Firebase project and platform configuration files.

5. Run the application:

```bash
flutter run
```

---

## 🔒 Security & Configuration

This repository is provided for portfolio and demonstration purposes.

Before running the application, configure your own Firebase services and credentials. Do not commit private API keys, service account credentials, or other sensitive configuration.

---

## 👥 Project Contributors

Developed as a group project.

**Repository maintained by:** [ghassenbhs27](https://github.com/ghassenbhs27)

---

## 📄 License

This project is available for educational and portfolio demonstration purposes. See the repository's [LICENSE](LICENSE) file for details.
