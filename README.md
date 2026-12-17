# Digital Skills Learning Application

## Project Overview

The Digital Skills Learning Application is an accessible mobile learning application designed to help older adults develop essential smartphone skills through structured tutorials and interactive practice activities.

The application was developed as part of the KMK3323 Human-Computer Interaction course at Universiti Malaysia Sarawak (UNIMAS).

## Project Objectives

- To design an accessible and user-friendly digital learning application for older adults.
- To provide step-by-step guidance for learning essential smartphone skills.
- To provide a safe simulated environment for independent practice.
- To evaluate the usability of the application among its target users.

## Target Users

Adults aged 40 years and above, particularly individuals who experience difficulties or lack confidence when using smartphone applications.

## Main Features

- Step-by-step Google Maps tutorial
- Interactive simulated practice activities
- Back and Repeat Step navigation controls
- Learning progress indicators
- Immediate feedback during learning activities
- Practice completion summary
- Guest access
- User registration and login using Firebase Authentication

## Learning Module

The Google Maps learning module guides users through five essential steps:

1. Open Google Maps.
2. Tap the search bar.
3. Type a place name.
4. Select the correct location.
5. Start navigation.

Users can reinforce their learning through a simulated practice activity without affecting their actual Google Maps application.

## Accessibility and Design Principles

The application incorporates Human-Computer Interaction and Universal Design principles, including:

- Simple and intuitive use
- Perceptible information
- Tolerance for error
- Recognition rather than recall
- User control and freedom
- Consistency and standards

The interface emphasises readable text, clearly labelled buttons, visual guidance, consistent navigation and supportive feedback.

## Technologies Used

| Technology | Purpose |
| --- | --- |
| FlutterFlow | Application design and development |
| Flutter | Cross-platform application framework |
| Dart | Application programming language |
| Firebase Authentication | User registration and authentication |
| Cloud Firestore | User information storage |
| Visual Studio Code | Source code management and inspection |
| Git and GitHub | Version control and source code repository |
| Figma | Initial interface prototyping |

## Project Structure

| Directory or File | Description |
| --- | --- |
| android/ | Android platform configuration |
| ios/ | iOS platform configuration |
| assets/ | Application images and resources |
| firebase/ | Firebase configuration and security rules |
| lib/ | Main application source code |
| lib/pages/ | Application screens and interfaces |
| lib/components/ | Reusable interface components |
| lib/auth/ | Authentication logic |
| lib/backend/ | Backend and database integration |
| lib/custom_code/ | Custom application functionality |
| test/ | Application testing files |
| web/ | Web platform configuration |
| pubspec.yaml | Project dependencies and configuration |

## Installation and Setup

### Prerequisites

- Flutter SDK compatible with the exported project
- Dart SDK
- Visual Studio Code or Android Studio
- Android SDK for Android development
- Appropriate Firebase configuration and access

### Running the Application

1. Clone or download this repository.
2. Open the project folder in Visual Studio Code or Android Studio.
3. Install the required dependencies using `flutter pub get`.
4. Connect an Android device or launch an emulator.
5. Run the application using `flutter run`.

Additional environment configuration may be required depending on the development platform.

## Future Enhancements

- Additional smartphone learning modules
- Expanded accessibility features
- Personalised learning experiences
- Improved learning progress tracking
- Further usability evaluation with older adults

## Academic Project Information

- **University:** Universiti Malaysia Sarawak (UNIMAS)
- **Course:** KMK3323 Human-Computer Interaction
- **Project:** Development of an Accessible Digital Skills Learning Application for Older Adults
- **Academic Session:** 2026/2027
- **Project Type:** Group Assignment

## Disclaimer

This application is developed for academic and educational purposes. The Google Maps practice activities are simulations intended to support learning in a safe environment. This project is not affiliated with Google.
