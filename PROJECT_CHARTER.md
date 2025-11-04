# Project Charter

## What are we building?

A simple task manager application that allows users to create and view tasks. The application will use a fake online REST API called JSONPlaceholder to simulate POST and GET requests.

## Architectural Decisions

- **Feature-First:** The project will be structured by feature, not by layer. This means that all the code related to a feature (e.g., tasks) will be located in the same directory.
- **Clean Architecture:** We will follow the principles of Clean Architecture to separate the business logic from the implementation details. This will make the code easier to maintain, test, and understand.

## Learning Goals

- Understand the lifecycle of HTTP requests in a Flutter application.
- Learn how to handle errors and exceptions in a structured way.
- Gain experience with the Dio package for making HTTP requests.
- Learn how to use the Freezed package to create immutable models.
- Understand the role of the Repository and Use Case patterns in a Clean Architecture.