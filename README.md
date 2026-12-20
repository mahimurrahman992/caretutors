# Nook — Mini Shop App

A small shopping app built with Flutter for the Jr. Flutter Developer home task. Users can browse products from the [DummyJSON](https://dummyjson.com/docs/products) API, search, filter by category, view product details, manage a cart that survives restarts, and place an order.

<p>
  <img src="docs/screenshots/home.png" width="180" alt="Home" />
  <img src="docs/screenshots/details.png" width="180" alt="Product details" />
  <img src="docs/screenshots/cart.png" width="180" alt="Cart" />
  <img src="docs/screenshots/checkout.png" width="180" alt="Checkout" />
  <img src="docs/screenshots/success.png" width="180" alt="Order placed" />
  <img src="docs/screenshots/home_dark.png" width="180" alt="Dark theme" />
</p>

## Environment

| | Version |
|---|---|
| Flutter | 3.47.0 (stable) |
| Dart | 3.13.0 |
| Platform | Android (iOS not tested) |

## How to run

```bash
flutter pub get
flutter run
```

No API key or extra setup is needed. Fonts are bundled in `assets/fonts`, so the app looks the same offline.

```bash
flutter test               # 13 unit and widget tests
flutter analyze            # no issues
flutter build apk --release
```

## State management: GetX

I chose **GetX** because one package covers the three things this app needs:

- **Reactive state** with `.obs` and `Obx`, so each widget rebuilds only when the value it reads changes (for example, only the cart badge rebuilds when the cart changes).
- **Dependency injection** with `Bindings`, so controllers are created once in `InitialBinding` and reached with `Get.find()`.
- **Navigation and snackbars** without passing `BuildContext` around.

It also keeps the code short, which makes it easy to read for anyone new to the project. Each feature has its own controller:

| Controller | Responsibility |
|---|---|
| `ProductController` | Product list, pagination, debounced search, category filter, view states, pull to refresh |
| `CategoryController` | Loads the category chips |
| `ProductDetailsController` | Loads one product by id |
| `CartController` | Add, +/−, remove, totals and persistence |
| `CheckoutController` | Subtotal, delivery charge, total and placing the order |
| `ThemeController` | Light/dark toggle that persists |

## Folder structure

```
lib/
├── main.dart                     App entry, registers services
├── app.dart                      ScreenUtil + GetMaterialApp setup
├── bindings/                     Controllers registered at startup
├── controllers/                  State and business logic (GetX)
├── core/
│   ├── constants/                API endpoints, page size, delivery charge
│   ├── enums/                    ViewStatus (loading, success, empty, error, noInternet)
│   ├── routes/                   Circular reveal page transition
│   ├── theme/                    AppColors, AppText (text style functions), AppTheme
│   └── utils/                    Price formatting, snackbar helper
├── models/                       Product, ProductPage, Category, CartItem
├── services/                     ApiService (GetConnect), StorageService (shared_preferences)
├── screens/                      One folder per screen
└── widgets/                      Reusable widgets grouped by feature (common, product, cart, checkout)
test/
├── controllers/                  Cart total and persistence logic
├── models/                       JSON parsing
└── widgets/                      Status views and quantity stepper
```

UI, state and data are separated: screens only compose widgets and call controller methods; controllers call `ApiService` and map JSON into models; `StorageService` is the only place that touches disk.

## Features

### Required

- [x] **Product list**: 2-column grid with thumbnail, title, price and rating. Loads 10 products at a time and fetches the next 10 when the user scrolls near the bottom.
- [x] **Search**: search bar with a 400 ms debounce that calls `/products/search`.
- [x] **Category filter**: horizontal chips loaded from `/products/categories`, plus an **All** chip.
- [x] **Product details**: swipeable image gallery, title, brand, rating, stock, description, and the discounted price with the original price struck through.
- [x] **Cart**: Add to cart on the details screen; cart screen with + / − buttons, remove (button or swipe), line totals, grand total, and an item count badge on the app bar.
- [x] **Persistence**: cart saved with `shared_preferences` and restored on launch.
- [x] **Checkout summary**: subtotal, fixed $5 delivery charge and total. **Place Order** clears the cart and shows a success screen.
- [x] **States**: shimmer loading, empty, error (with Retry) and no-internet (with Retry) states. Pull to refresh on the product list.

### Bonus

- [x] 13 tests: model parsing, cart total logic and persistence, plus widget tests
- [x] Light / dark theme toggle that persists
- [x] Hero animation from the grid image to the details gallery
- [x] Cached network images with shimmer placeholders
- [x] Release APK (see the GitHub release / email attachment)

### Extra touches

- Buttons shrink into a loader while working, then open the next page with a circular reveal from the button.
- Press-to-shrink feedback on cards, chips and buttons; staggered entrance animations; animated cart totals.
- Fully responsive with `flutter_screenutil`; text scaling is capped so layouts stay intact on small phones.

## Decisions worth knowing

- **Search and category together.** The API has no endpoint that combines them, so typing a search switches the chip back to **All**, and picking a chip clears the search. The header always shows what is being listed.
- **Prices.** Cart and checkout use the discounted price (`price × (1 − discountPercentage / 100)`, rounded to cents), the same price the user sees on the card.
- **Badge.** The badge shows the total quantity in the cart, not the number of distinct products.
- **Stock.** Quantity cannot go above the product's stock or below 1.
- **Place Order** sends the cart to DummyJSON's `POST /carts/add` before clearing it, so a failed request (for example, offline) keeps the cart and shows an error instead of losing the order.
- **Stale responses.** Each list request has an id; if the user types or switches chips quickly, older responses are ignored so they cannot overwrite newer results.

## Known limitations

- Tested on Android only; iOS was not run.
- The release APK is signed with the default debug key (no keystore is committed).
- Screenshots were captured from the same code running in a mobile-sized browser viewport.
- `ApiService` and `StorageService` keep a few generic helpers (authenticated requests, token storage) that this app does not use, so the services can be reused as the app grows.

## Credits

Product data from [DummyJSON](https://dummyjson.com). Fonts: [Manrope](https://fonts.google.com/specimen/Manrope) and [Instrument Serif](https://fonts.google.com/specimen/Instrument+Serif), both under the SIL Open Font License.
