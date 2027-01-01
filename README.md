<div align="center">

# Store App - New Trend 🛍️

**A Flutter store app to browse, search, filter, add and edit products from a REST API.**

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![REST API](https://img.shields.io/badge/REST_API-3F51B5?style=for-the-badge)

[![CI](https://github.com/nada-elasasy/StoreApp/actions/workflows/ci.yml/badge.svg)](https://github.com/nada-elasasy/StoreApp/actions/workflows/ci.yml)
[![Release APK](https://github.com/nada-elasasy/StoreApp/actions/workflows/release.yml/badge.svg)](https://github.com/nada-elasasy/StoreApp/actions/workflows/release.yml)

<a href="https://github.com/nada-elasasy/StoreApp/releases/latest/download/store_app.apk">
  <img src="https://img.shields.io/badge/Download-Android_APK-2EA44F?style=for-the-badge&logo=android&logoColor=white" alt="Download the Android APK" />
</a>

<br />

<img src="screenshots/home.png" width="180" alt="Home" />
<img src="screenshots/search.png" width="180" alt="Search" />
<img src="screenshots/category.png" width="180" alt="Category filter" />
<img src="screenshots/details.png" width="180" alt="Product details" />
<img src="screenshots/add.png" width="180" alt="Add product" />

</div>

## Table of contents

- [Features](#features)
- [How it works](#how-it-works)
- [Tech stack](#tech-stack)
- [Project structure](#project-structure)
- [Getting started](#getting-started)
- [Testing](#testing)
- [Author](#author)

## Features

| | Feature | Details |
| --- | --- | --- |
| 🛒 | **Product grid** | Image, title, price and rating for each product. |
| 🔎 | **Search** | Filter products by name as you type. |
| 🗂️ | **Categories** | One tap to show a single category. |
| 📄 | **Details page** | Large image, description, category and rating. |
| ➕ | **Add product** | Form with input validation. |
| ✏️ | **Edit product** | Update any product from its details page. |
| 🔄 | **Refresh and retry** | Pull to refresh, and retry when loading fails. |

> The demo API ([fakestoreapi.com](https://fakestoreapi.com)) does not store changes, so added and edited products disappear after a refresh.

## How it works

1. The app requests the products from the Fake Store API.
2. The categories are built from the loaded products.
3. Search and category filters run on the device.
4. Adding or editing sends a request and updates the list on screen.

## Tech stack

| Purpose | Tool |
| --- | --- |
| Framework | Flutter and Dart |
| State management | StatefulWidget and setState |
| Networking | http |
| Testing | flutter_test |
| CI/CD | GitHub Actions |

## Project structure

```
lib/
├── models/     # Product model
├── services/   # API requests
├── screens/    # Home, details and form pages
├── widgets/    # Product card
└── main.dart
```

## Getting started

```bash
git clone https://github.com/nada-elasasy/StoreApp
cd StoreApp
flutter pub get
flutter run
```

## Testing

```bash
flutter test
```

## Author

**Nada Mohamed El-Asasy**

- GitHub: [nada-elasasy](https://github.com/nada-elasasy)
- LinkedIn: [Nada Mohamed](https://www.linkedin.com/in/nada-mohammed-174917388)
