# online-shopping-flutter

A Flutter e-commerce application built with **Clean Architecture**, **`flutter_bloc`**, **`get_it`** dependency injection, and **Firebase** services (`firebase_auth`, `cloud_firestore`, `firebase_storage`).

## Features

- **Authentication**: Sign-in and sign-up flows backed by Firebase Auth
- **Product Catalog**: Firestore-powered product listings, category filtering, and search
- **Product Details & Variants**: Color and size selection with favorites support
- **Shopping Cart & Orders**: Cart state management and order placement workflow
- **Architecture**: Separation across `domain`, `data`, `presentation`, `core`, and `common` layers

## Project Structure

```text
lib/
├── common/
├── core/
├── data/
├── domain/
├── presentation/
├── main.dart
└── service_locator.dart
