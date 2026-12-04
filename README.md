# web-programming-project
# First Aid Application

## Project Description
The First Aid Application is a mobile application developed using Flutter and Dart. It aims to help users access basic first aid information and instructions for common medical emergencies.

## Main Features
- **Home Screen:** Provides access to the main application sections.
- **First Aid Categories:** Displays six categories: Bleeding, Burns, Choking, Fractures, Fainting, and CPR.
- **First Aid Instructions:** Provides step-by-step guidance and safety warnings for different medical conditions.
- **Search Functionality:** Allows users to search for first aid conditions by title, subtitle, summary, or keywords.
- **Emergency Assistance:** Provides access to emergency numbers and assistance options.
- **About Screen:** Displays information about the application and its purpose.

## Technologies Used
- Flutter
- Dart
- Material Design
- url_launcher package

## Code Overview
The application uses structured data models to organize first aid information:

- `FirstAidCategory`: Stores category details.
- `FirstAidCondition`: Stores medical condition information, keywords, instructions, and warnings.
- `FirstAidStep`: Stores each first aid instruction and its description.

The application also includes:
- A search function that matches user queries with stored condition information.
- Functions to retrieve conditions by category or ID.
- Emergency calling functionality using the `url_launcher` package, allowing users to open the phone application with a selected emergency number.

## Project Purpose
The application provides organized and accessible first aid guidance for educational purposes. It does not replace professional medical advice or emergency services.
