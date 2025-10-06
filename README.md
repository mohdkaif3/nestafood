# nestafood

🎯 Assignment Context
This repository contains the solution for the internship assignment, which requires developing a single, realistic workflow for ordering food from a local restaurant using the Flutter framework. The implementation strictly adheres to the provided architectural, testing, and quality guidelines.

📸 Application Screenshot
Please replace the line above with a link to your high-quality application screenshot (e.g., ![Menu Grid](assets/appscreenshots)).

💻 Project Overview & Principles
The application focuses solely on the menu browsing and cart interaction workflow, demonstrating competence in modern mobile development practices:

Key Principles
Architecture: Implemented using the Bloc State Management pattern for predictable and scalable state transitions (Menu loading, Cart updates, Filtering).

Design & Quality: The code base is architected following SOLID principles for high cohesion and low coupling.

Aesthetics: Utilizes an aesthetically pleasing and responsive design with custom UI elements (like the quantity stepper) to enhance the user experience.

Realism & Error Handling: The workflow includes realistic menu data (mocked) and proper error handling mechanisms to manage loading failures gracefully.

Workflow Features
Displaying menu items in a responsive grid.

Filtering items by category.

Interactive cart control (switching between single "Add" button and a quantity stepper).

Mock data repositories used in place of API integration.

🚀 How to Run the App
Follow these steps to get the NestaFood Menu App running on your local machine.

Prerequisites
Flutter SDK: Ensure you have the Flutter SDK installed (version 3.0 or higher recommended).

IDE: Install Visual Studio Code or Android Studio with the Flutter and Dart plugins.

Device: Have an Android or iOS emulator/simulator running, or connect a physical device.

Installation and Setup
Clone the Repository:

git clone [https://github.com/mohdkaif3/nestafood]
cd nesta-food-menu-app

Get Dependencies:
Navigate to the project directory in your terminal and run:

flutter pub get

Run the Application:
Ensure your target device (emulator/simulator) is running, then execute:

flutter run

The app should launch, displaying the main restaurant menu and loading the items via the MenuBloc.

🧪 Running Tests
Unit Tests for the core business logic (MenuBloc) are included to ensure stability and correctness. To run them, use the following command in the terminal:

flutter test
