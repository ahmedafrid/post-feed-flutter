# Post Feed Flutter App

This project is a demonstration of building, exporting, and refining a FlutterFlow project into a structured Flutter application. It showcases how UI composition, API integration, caching, reusable components, and navigation can be aligned into a clean, scalable design.

The goal is to reflect a real-world delivery approach where low-code speed meets maintainable Flutter development principles.

Author: Ahmed Afrid
Flutter version used: 3.32.5

## Project Overview
The application displays a feed of wellness-themed posts retrieved from a remote source. The posts are loaded, cached, rendered as cards, and navigated into detail pages.

It highlights:
* Remote API handling
* Persistent local caching
* Typed models for data handling
* Reusable UI components
* Page-level state handling and structure


## Setup & Run Instructions
flutter pub get
flutter run

If you are unable to run the application locally, a web-deployed version is available at:
https://post-feed-xwn0ys.flutterflow.app/
For best results, switch your browser to mobile view.


## Data Source
A GitHub raw JSON file is used as the external data endpoint.
This allows versioning, visibility, and easy modification of the dataset used in this app.

Network communication is performed using the http package over a GET request.
API handling resides in:
lib/backend/api_requests/api_calls.dart


## Design System
The theme system, including typography and color palette, is defined at:
lib/flutter_flow/flutter_flow_theme.dart
Fonts used:
* Outfit (primary)
* Inter (secondary)


## Data Model
Typed representation of post data is implemented in:
lib/backend/schema/structs/post_model_struct.dart
This structure models the remote response, holds mapped values, and is passed across pages and components.


## Pages and Components
The application maintains separation between screens and components.
Each page defines its UI and related state model.
Example:
lib/pages/home/home_model.dart
This page contains reusable logic blocks, including a shared fetchPosts method invoked on:
* Initial load
* Pull-to-refresh
* Retry actions after failure
Card rendering is handled using a dedicated component that accepts postModel as its input.

## Custom Functions
Reused functionality such as date formatting or cache expiry evaluation is stored in:
lib/flutter_flow/custom_functions.dart


## Caching Strategy
Caching is implemented through FlutterFlow AppState persisted using SharedPreferences.
The system:
* Stores the fetched post list
* Tracks a timestamp to determine freshness
* Loads cached data immediately when valid
This improves responsiveness and reduces redundant network calls.

## Loading and Feedback States
Loading:
Shimmer-style skeleton components are displayed while content is being retrieved.
Empty / Success States:
Dedicated components communicate visual states cleanly using bottom sheet.

Error Handling:
Errors surface via an errorDialogue component, which accepts a message and retry action callback.


### Improvements for Future Enhancements
A few logical next steps include:
1. Infinite scroll / pagination - Efficient handling of large data sets.
2. Migration to explicit state management (e.g. BLoC/Riverpod) - Useful when AppState grows in complexity.
3. Repository abstraction - Separating API, caching, and mapping responsibilities into distinct units.
4. Unit tests for data freshness and caching policy - To validate edge cases.


### Architectural Notes
This application follows a pragmatic clean approach suitable for the scope. Rather than introducing heavy abstractions prematurely, the chosen patterns favor clarity, extendability, and low ceremony:

* API logic is isolated
* UI components are reusable and self-contained
* Theme is centralized
* Data is modeled explicitly
* Logic is encapsulated in page state
* Caching uses lightweight persistence


