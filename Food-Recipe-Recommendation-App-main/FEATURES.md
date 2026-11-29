# Quick Recipe App - Features Documentation

## Complete Feature Overview

### 1. Authentication System

#### Login Screen
- Email-based login
- Password validation
- Error handling and user feedback
- Link to registration for new users
- Beautiful gradient UI with Material Design

**Location**: `lib/screens/login_screen.dart`

#### Registration Screen
- Full name input
- Email registration
- Password creation with confirmation
- Password strength validation (minimum 6 characters)
- Duplicate email prevention
- Auto-login after successful registration

**Location**: `lib/screens/register_screen.dart`

#### Authentication Service
- Secure user storage using SharedPreferences
- User session management
- Logout functionality
- User preference persistence

**Location**: `lib/services/auth_service.dart`

---

### 2. Home Screen with Advanced Filtering

#### Search Functionality
- Real-time recipe search
- Search by recipe name
- Search by recipe description
- Instant results as you type

#### Category Filtering
- **Vegetarian (Veg)** - Recipes without meat
- **Non-Vegetarian (Non-Veg)** - Meat-based recipes
- **Egg** - Egg-based recipes
- Multi-select filtering capability

#### Age Group Filtering
- **Kids** - Simple, kid-friendly recipes
- **Teen** - Recipes suitable for teenagers
- **Adult** - Regular recipes for adults
- **Senior** - Easy-to-digest recipes for seniors

#### Recipe Display
- Grid layout (2 columns)
- Recipe cards with:
  - High-quality images
  - Recipe name
  - Cooking time
  - Rating and review count
  - Quick tap to view details

**Location**: `lib/screens/home_screen.dart`

---

### 3. Recipe Detail Screen

#### Full Recipe Information
- Large recipe image with gradient overlay
- Recipe name and rating
- Quick info cards:
  - Prep time
  - Cook time
  - Number of servings

#### Category Information
- Dietary category badge
- Age group suitability badge

#### Ingredients Section
- Complete ingredient list
- Formatted with bullet points
- Easy-to-read layout

#### Cooking Steps Section
- Numbered steps (1-based)
- Step-by-step instructions
- Clear visual hierarchy

#### Nutritional Information
- Comprehensive nutritional breakdown:
  - **Calories** (kcal)
  - **Protein** (grams)
  - **Carbohydrates** (grams)
  - **Fat** (grams)
  - **Fiber** (grams)
  - **Sodium** (milligrams)

#### Favorite Management
- One-tap favorite button
- Visual feedback (red heart when favorited)
- Toast notification on action

**Location**: `lib/screens/recipe_detail_screen.dart`

---

### 4. Profile Management

#### User Profile Display
- Profile picture placeholder
- User name
- Email address
- Personal bio section

#### Edit Profile
- Inline editing mode
- Update name
- Update bio
- Save/Cancel functionality
- Success notification

#### User Statistics
- Number of favorite recipes
- Cooked count
- Shared count

#### Account Settings
- Privacy & Security
- Notifications preferences
- About section
- Logout button

**Location**: `lib/screens/profile_screen.dart`

---

### 5. Favorites System

#### Favorite Management
- Add/remove recipes from favorites
- Persistent storage across sessions
- Quick access to favorite recipes

#### Favorites Screen
- List view of all favorite recipes
- Recipe preview with:
  - Image
  - Name and description
  - Cooking time
  - Rating
- One-tap removal from favorites
- Tap to view full recipe details

#### User Integration
- Favorites linked to user account
- Favorites persist after logout/login

**Location**: `lib/screens/favorites_screen.dart`

---

### 6. Add Recipe Screen

#### Recipe Creation Form
Users can create custom recipes with:

**Basic Information**
- Recipe name
- Recipe description
- Image URL (optional)

**Categorization**
- Dietary category dropdown
- Age group dropdown

**Cooking Information**
- Prep time (minutes)
- Cook time (minutes)
- Number of servings

**Ingredients**
- Multi-line input
- One ingredient per line
- Automatic parsing

**Cooking Steps**
- Multi-line input
- One step per line
- Numbered display

**Nutritional Information**
- Calories (kcal)
- Protein (grams)
- Carbohydrates (grams)
- Fat (grams)
- Fiber (grams)
- Sodium (milligrams)

#### Features
- Input validation
- Error handling
- Success notification
- Auto-redirect to home after creation

**Location**: `lib/screens/add_recipe_screen.dart`

---

### 7. Sample Recipes Database

The app comes with 14 pre-loaded recipes:

#### Kids Recipes (Vegetarian)
1. **Veggie Pasta** - Mixed vegetables pasta
2. **Cheesy Vegetable Bake** - Baked vegetables with cheese

#### Kids Recipes (Non-Vegetarian)
3. **Mild Chicken Curry** - Tender chicken in creamy sauce
4. **Soft Fish Fingers** - Breaded fish

#### Teen Recipes (Vegetarian)
5. **Thai Green Curry with Vegetables** - Aromatic Thai curry
6. **Spicy Paneer Tikka** - Marinated paneer

#### Teen Recipes (Non-Vegetarian)
7. **Tandoori Chicken** - Spiced roasted chicken
8. **Egg Fried Rice** - Fluffy rice with eggs

#### Adult Recipes (Vegetarian)
9. **Mushroom Risotto** - Creamy Italian rice
10. **Quinoa Buddha Bowl** - Nutritious bowl

#### Adult Recipes (Non-Vegetarian)
11. **Pan-Seared Salmon** - Perfectly seared salmon
12. **Beef Stew** - Hearty slow-cooked stew

#### Senior Recipes (Vegetarian)
13. **Soft Lentil Soup** - Easy to digest

#### Senior Recipes (Non-Vegetarian)
14. **Soft Baked Chicken Breast** - Tender baked chicken

**Location**: `lib/services/recipe_service.dart`

---

## Data Models

### Recipe Model
```dart
- id: String
- name: String
- description: String
- imageUrl: String
- ingredients: List<String>
- steps: List<String>
- prepTime: int
- cookTime: int
- servings: int
- category: String (veg, non-veg, egg)
- ageGroup: String (kids, teen, adult, senior)
- nutrients: Nutrients
- rating: double
- reviews: int
```

### Nutrients Model
```dart
- calories: double
- protein: double
- carbs: double
- fat: double
- fiber: double
- sodium: double
```

### User Model
```dart
- id: String
- name: String
- email: String
- profileImage: String?
- bio: String?
- favoriteRecipeIds: List<String>
```

---

## Services

### AuthService
Handles all authentication operations:
- User registration
- User login
- Session management
- Favorite management
- Profile updates

### RecipeService
Manages recipe data:
- Retrieve all recipes
- Filter by category
- Filter by age group
- Search recipes
- Combined filtering
- Get recipe by ID
- Add custom recipes

---

## UI/UX Features

### Color Scheme
- **Primary**: Deep Orange (#FF6F00)
- **Secondary**: Orange shades
- **Background**: Light gray (#F5F5F5)
- **Text**: Dark gray/black

### Navigation
- Bottom navigation bar with:
  - Home
  - Favorites
  - Logout
- AppBar navigation
- Push/Pop navigation

### Visual Feedback
- Loading indicators
- Error messages
- Success notifications
- Visual confirmation for actions

---

## Technical Features

### State Management
- StatefulWidget for local state
- Service-based architecture

### Data Persistence
- SharedPreferences for user data
- Local recipe database

### Error Handling
- Input validation
- Exception handling
- User-friendly error messages

### Performance
- Efficient list rendering
- Lazy loading capability
- Optimized search algorithm

---

## Future Enhancement Possibilities

1. Cloud synchronization
2. Social sharing
3. Recipe ratings
4. Shopping list generation
5. Meal planning
6. Video tutorials
7. Multi-language support
8. Dark mode
9. Dietary restriction filters
10. Recipe collections

---

## Installation & Setup

### Requirements
- Flutter 3.0.0+
- Dart 3.0.0+
- Android Studio / Xcode

### Quick Start
```bash
flutter pub get
flutter run
```

---

## API Integration Points

Ready to integrate with:
- Recipe database APIs
- User authentication services
- Image hosting services
- Analytics platforms

---

**Version**: 1.0.0
**Last Updated**: May 2024
