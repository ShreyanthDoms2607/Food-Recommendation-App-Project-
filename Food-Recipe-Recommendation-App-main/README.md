# Quick Recipe App - Flutter Edition

A comprehensive recipe application built with Flutter and Dart, featuring user authentication, recipe management, and personalized recommendations.

## Features

### 🔐 Authentication
- User registration and login
- Secure authentication with local storage
- User profile management

### 🍳 Recipe Management
- Browse recipes with detailed information
- Add your own custom recipes
- Search functionality for finding recipes
- Filter recipes by:
  - **Category**: Vegetarian, Non-Vegetarian, Egg
  - **Age Group**: Kids, Teen, Adult, Senior

### ❤️ Favorites
- Save favorite recipes
- Quick access to your saved recipes
- One-tap removal from favorites

### 👤 User Profile
- Edit profile information
- View user statistics
- Account settings
- Logout functionality

### 📊 Recipe Details
- Complete ingredient lists
- Step-by-step cooking instructions
- Comprehensive nutritional information including:
  - Calories
  - Protein
  - Carbohydrates
  - Fat
  - Fiber
  - Sodium
- Cooking times and servings
- Recipe ratings and reviews

## Project Structure

```
lib/
├── main.dart                          # App entry point
├── models/
│   ├── recipe.dart                   # Recipe model with nutrients
│   └── user.dart                     # User model
├── screens/
│   ├── login_screen.dart             # Login screen
│   ├── register_screen.dart          # Registration screen
│   ├── home_screen.dart              # Home with recipes list
│   ├── recipe_detail_screen.dart     # Recipe details
│   ├── profile_screen.dart           # User profile
│   ├── favorites_screen.dart         # Favorite recipes
│   └── add_recipe_screen.dart        # Add new recipe
└── services/
    ├── auth_service.dart             # Authentication logic
    └── recipe_service.dart           # Recipe data management
```

## Getting Started

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK (3.0.0 or higher)
- Android Studio or Xcode for emulator

### Installation

1. Clone the repository
```bash
git clone <repository-url>
cd quick_recipe_app
```

2. Install dependencies
```bash
flutter pub get
```

3. Run the app
```bash
flutter run
```

## Dependencies

- **provider**: State management
- **shared_preferences**: Local data persistence
- **image_picker**: Image selection
- **http**: HTTP requests
- **cupertino_icons**: iOS-style icons

## Sample Recipes

The app comes pre-loaded with 14 sample recipes including:

### Kids Recipes
- Veggie Pasta
- Cheesy Vegetable Bake
- Mild Chicken Curry
- Soft Fish Fingers

### Teen Recipes
- Thai Green Curry with Vegetables
- Spicy Paneer Tikka
- Tandoori Chicken
- Egg Fried Rice

### Adult Recipes
- Mushroom Risotto
- Quinoa Buddha Bowl
- Pan-Seared Salmon
- Beef Stew

### Senior Recipes
- Soft Lentil Soup
- Soft Baked Chicken Breast

## Features In Detail

### Search Functionality
- Real-time recipe search across all recipes
- Search by name and description

### Filtering System
- Filter by dietary preference (veg, non-veg, egg)
- Filter by age group suitability
- Combine multiple filters for precise results

### Nutritional Information
- Complete macronutrient breakdown
- Calorie counting
- Dietary fiber information
- Sodium tracking

### User Authentication
- Email and password registration
- Secure login
- User profile customization
- Favorite recipes management

## Adding Custom Recipes

1. Navigate to the home screen
2. Tap the "+" (Add Recipe) floating action button
3. Fill in recipe details:
   - Name and description
   - Category and age group
   - Cooking times
   - Ingredients (one per line)
   - Cooking steps (one per line)
   - Nutritional information
4. Tap "Add Recipe"

## Architecture

The app follows a clean architecture pattern with:
- **Models**: Data structures (Recipe, User, Nutrients)
- **Services**: Business logic (AuthService, RecipeService)
- **Screens**: UI components

## Color Scheme

- **Primary**: Deep Orange (#FF6F00)
- **Secondary**: Orange tones
- **Background**: Light gray
- **Accent**: Various colors for data visualization

## Future Enhancements

- Cloud-based recipe storage
- Social sharing features
- Recipe rating system
- Shopping list generation
- Meal planning
- Video cooking tutorials
- Multi-language support

## License

This project is open source and available under the MIT License.

## Support

For issues and suggestions, please contact the development team.

---

**Version**: 1.0.0
**Last Updated**: May 2024
