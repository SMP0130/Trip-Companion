# Trip Companion

A SwiftUI travel app for planning trips, checking the destination's weather and tracking spending abroad, with every expense converted to Indian rupees.

<p align="center">
  <img src="Screenshots/01-splash.png" width="200" alt="Splash screen">
  <img src="Screenshots/02-onboarding.png" width="200" alt="Onboarding">
  <img src="Screenshots/07-trip-list.png" width="200" alt="Trip list">
</p>

## Features

- **Plan trips:** search for any city, pick start and end dates, and set a budget in ₹
- **Destination weather:** a daily forecast with temperatures and weather icons for the trip's location
- **Expenses in any currency:** log an amount in the local currency and see it converted to ₹ live, at today's rate
- **Budget tracking:** a progress bar and ring show how much of the budget is spent, and turn red when the trip goes over budget
- **Categories:** food, transport, stay, shopping and other
- **Offline storage:** trips and expenses are saved on the device with SwiftData
- **First launch:** a splash screen and a three-page onboarding, shown once

## Screenshots

| Add a trip | Add an expense | Trip details |
|:---:|:---:|:---:|
| <img src="Screenshots/04-add-trip.png" width="220"> | <img src="Screenshots/05-add-expense.png" width="220"> | <img src="Screenshots/06-trip-detail.png" width="220"> |

| Empty state | Onboarding | Splash |
|:---:|:---:|:---:|
| <img src="Screenshots/03-empty-trips.png" width="220"> | <img src="Screenshots/02-onboarding.png" width="220"> | <img src="Screenshots/01-splash.png" width="220"> |

## Tech

- **SwiftUI** for all screens
- **SwiftData** for persistence: `Trip` and `ExpenseModel` are `@Model` classes in a one-to-many relationship (`@Relationship` with a cascade delete rule and an inverse)
- **async/await with URLSession** for networking, and **Codable** for decoding the JSON responses
- **MVVM** for the city search: an `@Observable` view model with a debounced search using `.task(id:)`
- **@AppStorage** to remember whether onboarding has been completed
- Computed properties for the trip totals (`totalSpent`, `progress`, `isOverBudget`), so they are never stored and can't go out of sync

## APIs

All three are free and need no API key.

| API | Used for |
|---|---|
| [Open-Meteo Geocoding](https://open-meteo.com/en/docs/geocoding-api) | City search: name, country and coordinates |
| [Open-Meteo Forecast](https://open-meteo.com/en/docs) | Daily max/min temperature and weather code |
| [ExchangeRate-API Open Access](https://www.exchangerate-api.com/docs/free) | Currency → INR rates |

Weather data by [Open-Meteo.com](https://open-meteo.com/) (CC BY 4.0). [Rates by Exchange Rate API](https://www.exchangerate-api.com).

## Project structure

All source files are in the `Trip Companian` folder:

| Role | Files |
|---|---|
| Models | `TripModel`, `ExpenseModel`, `ExpenseCategory`, `GeocodingModel`, `WeatherForcastModel`, `ExchangeRateModel` |
| Networking | `APIService` |
| View model | `AddTripViewModel` |
| Views | `RootView`, `SplashScreen`, `OnboardingView`, `TripListView`, `TripDetailView`, `AddTripView`, `AddExpenseView` |

## Requirements

- Xcode with the iOS 27.3 SDK
- iOS 27.3 or later

## Running it

1. Clone the repo and open `Trip Companion.xcodeproj` in Xcode.
2. Choose an iPhone simulator and press **Run**. No API keys or setup are needed.

## Planned

- Unit tests for the trip totals, the weather-code mapping and the forecast conversion
- Editing trips and expenses
- Spending charts by category
