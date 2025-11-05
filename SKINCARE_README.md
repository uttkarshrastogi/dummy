# SkinCare AI - Personalized Skincare Routine Website

A Flutter web application that analyzes your skin type and creates personalized morning and evening skincare routines.

## Features

### 🔍 Smart Skin Analysis
- Interactive questionnaire to determine your skin type (Normal, Dry, Oily, Combination, Sensitive)
- Questions about skin feel, pore size, reactions, and product behavior
- Takes into account age, climate, allergies, and specific skin concerns

### 💆 Personalized Recommendations
- Custom morning and evening skincare routines
- Product recommendations based on your skin type and concerns
- Detailed usage instructions for each product
- Benefits and descriptions for every step

### 📋 Comprehensive Coverage
- Addresses multiple skin concerns:
  - Acne
  - Aging
  - Hyperpigmentation
  - Redness
  - Dullness
  - Texture issues

### 💡 Expert Tips
- Personalized skincare tips based on your skin type
- Best practices for product application
- Lifestyle recommendations for better skin health

## Project Structure

```
lib/features/skincare/
├── data/
│   └── skincare_service.dart          # Business logic for skin analysis and routine generation
├── domain/
│   └── models/
│       ├── skin_type.dart             # Skin type enum and analysis model
│       └── skincare_routine.dart      # Product and routine models
└── presentation/
    ├── pages/
    │   ├── home_page.dart             # Landing page with app intro
    │   ├── questionnaire_page.dart    # Multi-step skin analysis form
    │   └── results_page.dart          # Displays personalized routine
    └── widgets/
        └── product_card.dart          # Reusable product display card
```

## How It Works

### 1. Skin Analysis Algorithm
The app uses a scoring system to determine skin type:
- Analyzes 4 key questions about skin characteristics
- Scores responses for dry, oily, and sensitive indicators
- Determines the dominant skin type based on scores
- Detects combination skin when both dry and oily scores are high

### 2. Routine Generation
Based on your analysis, the app creates:
- **Morning Routine**: Cleanser → Toner → Serum → Moisturizer → Sunscreen
- **Evening Routine**: Oil Cleanser → Cleanser → Exfoliant → Treatment → Night Cream

### 3. Smart Recommendations
- Product types adjust based on skin type (e.g., gel moisturizer for oily skin)
- Additional treatments added for specific concerns (e.g., Retinol for aging)
- Safer options for sensitive skin and allergies
- Climate-appropriate recommendations

## Running the Application

### Prerequisites
- Flutter SDK (3.0 or higher)
- Chrome, Edge, or Firefox for web preview

### Commands

```bash
# Get dependencies
flutter pub get

# Run on Chrome
flutter run -d chrome

# Build for web deployment
flutter build web

# The built files will be in build/web/
```

### For Web Deployment
After building, deploy the `build/web` directory to any static hosting service:
- GitHub Pages
- Netlify
- Vercel
- Firebase Hosting
- AWS S3 + CloudFront

## User Flow

1. **Home Page**: Welcome screen with features overview
2. **Questionnaire**: 6-step form covering:
   - Skin feel and texture
   - Pore size
   - Skin sensitivity
   - Product reactions
   - Skin concerns
   - Personal details (age, climate, allergies)
3. **Results**: Three tabs showing:
   - Morning routine with step-by-step products
   - Evening routine with detailed instructions
   - Expert tips tailored to your skin type

## Key Features Implementation

### Responsive Design
- Gradient backgrounds for visual appeal
- Card-based layouts for easy reading
- Expandable product cards with full details
- Progress indicator during questionnaire

### User Experience
- Form validation to ensure all questions are answered
- Navigation buttons (Back/Next)
- Tab-based results view
- "Retake Quiz" option for new analysis

### Product Information
Each recommended product includes:
- Category (Cleanser, Toner, Serum, etc.)
- Description and purpose
- How to use instructions
- Key benefits
- Color-coded visual indicators

## Customization

### Adding New Products
Edit `lib/features/skincare/data/skincare_service.dart` and modify the helper methods:
- `_getCleanser()`
- `_getToner()`
- `_getMoisturizer()`
- `_getNightMoisturizer()`

### Adding New Skin Concerns
1. Add concern to questionnaire in `questionnaire_page.dart`
2. Add logic in `generateRoutine()` method to recommend appropriate products

### Adjusting Analysis Algorithm
Modify the `analyzeSkinType()` method in `skincare_service.dart` to adjust scoring weights

## Future Enhancements

Potential features to add:
- User accounts to save routines
- Product recommendations with actual brand names and prices
- Integration with e-commerce APIs
- Before/after photo tracking
- Reminder notifications for routine steps
- Community reviews and ratings
- Dermatologist consultation booking
- Ingredient analysis and allergy checking

## Technologies Used

- **Flutter**: Cross-platform UI framework
- **Material Design 3**: Modern, accessible UI components
- **Dart**: Programming language

## License

This project is open source and available for educational purposes.

## Support

For issues or questions about running the app, please check:
- [Flutter Documentation](https://docs.flutter.dev/)
- [Flutter Web Setup](https://docs.flutter.dev/get-started/web)

---

Built with ❤️ using Flutter
