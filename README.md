# Universities Browser App

A simple iOS app that shows a list of universities (for passed country name), caches them on the device, and lets you tap one to see its
details. Built using **VIPER** + **Clean Architecture**, split into multiple
**Swift Package Manager** packages.

## How to Run

1. Open `UniversitiesApp.xcodeproj` in Xcode.
2. Pick the `UniversitiesApp` scheme and run on iOS 15.1+.
3. On launch, the app fetches universities from:
   `http://universities.hipolabs.com/search?country=United%20Arab%20Emirates`
   and saves them locally. If there's failure from server side, it shows the last saved
   list instead.

## How It Works

1. **Listing screen** loads → calls the API → saves the result to the local
   database (cache).
2. If the API call fails, it loads from the cache instead. If the cache is
   also empty, it shows an error screen with a "Try Again" button.
3. Tap a university → its data is passed straight to the **Details screen**
   (no extra API call).
4. On the Details screen, tap **Refresh** → this tells the Listing screen to
   re-fetch from the API and update the cache, then sends the updated data
   back to Details.

## Project Structure (Packages)

- **DomainKit** — the shared `University` model used everywhere, plus a small
  in-memory store used to pass refreshed data between screens.
- **NetworkKit** — handles all networking (building requests, calling the API,
  decoding responses, error handling). Has its own unit tests.
- **PersistenceKit** — the local database (CoreData) used for caching the
  university list.
- **CommonUI** — shared SwiftUI views like loading and error screens, used by
  both features.
- **ListingFeature** — the university list screen (Module A).
- **DetailsFeature** — the university details screen (Module B).

## Dependency Graph

  -  NetworkKit
  - PersistenceKit (→ DomainKit)
  - CommonUI
  - ListingFeature (→ DomainKit, NetworkKit, PersistenceKit, CommonUI)
  - DetailsFeature (→ DomainKit, CommonUI)

UniversitiesApp (app target)
  → ListingFeature, DetailsFeature, DomainKit
  

## Architecture

- Each screen follows **VIPER**: View, Interactor, Presenter, Entity, Router.
- The **Presenter** is an `ObservableObject` that holds the screen's state,
  and the **View** is built in SwiftUI but shown inside a `UIViewController`
  using `UIHostingController`.
- All navigation (push/pop between screens) is handled by an
  `AppCoordinator` using `UINavigationController` — no SwiftUI navigation.
- Network calls and database access use `async/await`. UI updates always
  happen on the main thread (`@MainActor`).
  
## Data Flow

1. App launches → `AppCoordinator` starts `ListingFeature`.
2. Listing's Interactor calls `NetworkKit` → on success, caches the result via
   `PersistenceKit` and publishes it to the Presenter.
3. On API failure, Listing reads from `PersistenceKit`'s cache; if empty, shows
   `CommonUI.ErrorView` with a retry action.
4. Selecting a row passes the selected `University` (a `DomainKit` model)
   directly to `DetailsFeature` — no re-fetch.
5. Tapping **Refresh** on Details notifies the host via `DetailsModuleDelegate`,
   which calls `ListingRefreshable.refreshUniversities()` (re-fetch + re-cache),
   then looks up the updated record in `UniversityStore` and pushes it back to
   Details.

## Trade-offs

- **`University.id`** is derived from `name + country` rather than a stable
  server-provided ID, since the API doesn't supply one. This is sufficient for
  this dataset but could mismatch on renamed/duplicate entries.
