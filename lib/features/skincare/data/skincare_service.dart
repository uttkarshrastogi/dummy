import '../domain/models/skin_type.dart';
import '../domain/models/skincare_routine.dart';

class SkincareService {
  SkincareRoutine generateRoutine(SkinAnalysis analysis) {
    List<SkincareProduct> morningRoutine = [];
    List<SkincareProduct> eveningRoutine = [];
    List<String> tips = [];

    // Morning Routine - Cleanser
    morningRoutine.add(_getCleanser(analysis.skinType, true));

    // Toner
    morningRoutine.add(_getToner(analysis.skinType));

    // Serum based on concerns
    if (analysis.concerns.contains('Aging') || analysis.age > 30) {
      morningRoutine.add(SkincareProduct(
        name: 'Vitamin C Serum',
        category: 'Serum',
        description: 'Brightening and anti-aging serum',
        usage: 'Apply 2-3 drops to face and neck',
        benefits: ['Brightens skin', 'Reduces dark spots', 'Anti-aging'],
      ));
    }

    if (analysis.concerns.contains('Acne')) {
      morningRoutine.add(SkincareProduct(
        name: 'Niacinamide Serum',
        category: 'Serum',
        description: 'Controls oil and reduces inflammation',
        usage: 'Apply to clean skin before moisturizer',
        benefits: ['Reduces acne', 'Minimizes pores', 'Brightens skin'],
      ));
    }

    // Moisturizer
    morningRoutine.add(_getMoisturizer(analysis.skinType));

    // Sunscreen (always in AM)
    morningRoutine.add(SkincareProduct(
      name: 'Broad Spectrum SPF 50',
      category: 'Sunscreen',
      description: 'UV protection for daily use',
      usage: 'Apply generously as last step, reapply every 2 hours',
      benefits: ['Protects from UV damage', 'Prevents premature aging', 'Prevents dark spots'],
    ));

    // Evening Routine - Cleanser (oil-based for makeup removal)
    eveningRoutine.add(SkincareProduct(
      name: 'Oil Cleanser',
      category: 'First Cleanser',
      description: 'Removes makeup and sunscreen',
      usage: 'Massage onto dry skin, add water to emulsify, rinse',
      benefits: ['Removes makeup', 'Deep cleansing', 'Gentle on skin'],
    ));

    // Second cleanser
    eveningRoutine.add(_getCleanser(analysis.skinType, false));

    // Exfoliant (2-3 times per week)
    if (!analysis.hasAllergies && analysis.skinType != SkinType.sensitive) {
      eveningRoutine.add(SkincareProduct(
        name: 'Chemical Exfoliant (AHA/BHA)',
        category: 'Exfoliant',
        description: 'Removes dead skin cells',
        usage: 'Use 2-3 times per week after cleansing',
        benefits: ['Smooths texture', 'Unclogs pores', 'Brightens skin'],
      ));
    }

    // Treatment serum
    if (analysis.concerns.contains('Aging') || analysis.age > 25) {
      eveningRoutine.add(SkincareProduct(
        name: 'Retinol Serum',
        category: 'Treatment',
        description: 'Anti-aging powerhouse',
        usage: 'Start 2x per week, gradually increase. Use pea-sized amount',
        benefits: ['Reduces fine lines', 'Improves texture', 'Boosts collagen'],
      ));
    }

    if (analysis.concerns.contains('Hyperpigmentation')) {
      eveningRoutine.add(SkincareProduct(
        name: 'Alpha Arbutin Serum',
        category: 'Treatment',
        description: 'Fades dark spots and evens skin tone',
        usage: 'Apply to clean skin',
        benefits: ['Fades dark spots', 'Evens skin tone', 'Brightens'],
      ));
    }

    // Moisturizer
    eveningRoutine.add(_getNightMoisturizer(analysis.skinType));

    // Generate tips
    tips = _generateTips(analysis);

    return SkincareRoutine(
      morningRoutine: morningRoutine,
      eveningRoutine: eveningRoutine,
      tips: tips,
    );
  }

  SkincareProduct _getCleanser(SkinType skinType, bool isMorning) {
    switch (skinType) {
      case SkinType.dry:
      case SkinType.sensitive:
        return SkincareProduct(
          name: 'Gentle Hydrating Cleanser',
          category: 'Cleanser',
          description: 'Creamy, non-foaming cleanser',
          usage: 'Massage onto damp skin, rinse with lukewarm water',
          benefits: ['Gentle cleansing', 'Maintains moisture', 'Non-irritating'],
        );
      case SkinType.oily:
        return SkincareProduct(
          name: 'Foaming Gel Cleanser',
          category: 'Cleanser',
          description: 'Deep cleansing gel for oily skin',
          usage: 'Lather with water, massage, rinse thoroughly',
          benefits: ['Controls oil', 'Deep cleansing', 'Refreshing'],
        );
      case SkinType.combination:
        return SkincareProduct(
          name: 'Balancing Cleanser',
          category: 'Cleanser',
          description: 'Gentle yet effective for all areas',
          usage: 'Massage onto damp skin, rinse well',
          benefits: ['Balances skin', 'Gentle cleansing', 'Versatile'],
        );
      case SkinType.normal:
        return SkincareProduct(
          name: 'Gentle Foaming Cleanser',
          category: 'Cleanser',
          description: 'Mild cleanser for daily use',
          usage: 'Apply to damp skin, lather, rinse',
          benefits: ['Clean skin', 'Maintains balance', 'Refreshing'],
        );
    }
  }

  SkincareProduct _getToner(SkinType skinType) {
    switch (skinType) {
      case SkinType.dry:
      case SkinType.sensitive:
        return SkincareProduct(
          name: 'Hydrating Toner',
          category: 'Toner',
          description: 'Adds extra layer of hydration',
          usage: 'Pat onto clean skin or use with cotton pad',
          benefits: ['Hydrates', 'Preps skin', 'Soothes'],
        );
      case SkinType.oily:
        return SkincareProduct(
          name: 'Pore Minimizing Toner',
          category: 'Toner',
          description: 'Balances and refines pores',
          usage: 'Apply with cotton pad, avoiding eye area',
          benefits: ['Minimizes pores', 'Controls oil', 'Refreshes'],
        );
      case SkinType.combination:
      case SkinType.normal:
        return SkincareProduct(
          name: 'Balancing Toner',
          category: 'Toner',
          description: 'pH balancing and hydrating',
          usage: 'Apply to clean skin',
          benefits: ['Balances pH', 'Hydrates', 'Preps skin'],
        );
    }
  }

  SkincareProduct _getMoisturizer(SkinType skinType) {
    switch (skinType) {
      case SkinType.dry:
        return SkincareProduct(
          name: 'Rich Hydrating Cream',
          category: 'Moisturizer',
          description: 'Deeply nourishing cream',
          usage: 'Apply generously to face and neck',
          benefits: ['Deep hydration', 'Nourishing', 'Locks in moisture'],
        );
      case SkinType.oily:
        return SkincareProduct(
          name: 'Oil-Free Gel Moisturizer',
          category: 'Moisturizer',
          description: 'Lightweight, non-greasy hydration',
          usage: 'Apply thin layer to face',
          benefits: ['Hydrates without oil', 'Non-greasy', 'Lightweight'],
        );
      case SkinType.combination:
        return SkincareProduct(
          name: 'Lightweight Lotion',
          category: 'Moisturizer',
          description: 'Balanced hydration for all areas',
          usage: 'Apply to face and neck',
          benefits: ['Balanced hydration', 'Non-greasy', 'Versatile'],
        );
      case SkinType.sensitive:
        return SkincareProduct(
          name: 'Soothing Barrier Cream',
          category: 'Moisturizer',
          description: 'Gentle, fragrance-free moisturizer',
          usage: 'Apply to face avoiding irritated areas',
          benefits: ['Soothes', 'Repairs barrier', 'Gentle'],
        );
      case SkinType.normal:
        return SkincareProduct(
          name: 'Daily Hydrating Lotion',
          category: 'Moisturizer',
          description: 'Everyday moisture',
          usage: 'Apply morning and evening',
          benefits: ['Hydrates', 'Protects', 'Comfortable'],
        );
    }
  }

  SkincareProduct _getNightMoisturizer(SkinType skinType) {
    switch (skinType) {
      case SkinType.dry:
      case SkinType.sensitive:
        return SkincareProduct(
          name: 'Intensive Night Cream',
          category: 'Night Moisturizer',
          description: 'Rich overnight treatment',
          usage: 'Apply as last step before bed',
          benefits: ['Deep repair', 'Intense hydration', 'Nourishing'],
        );
      case SkinType.oily:
        return SkincareProduct(
          name: 'Nighttime Gel Moisturizer',
          category: 'Night Moisturizer',
          description: 'Lightweight overnight hydration',
          usage: 'Apply thin layer before bed',
          benefits: ['Hydrates', 'Non-comedogenic', 'Repairs'],
        );
      default:
        return SkincareProduct(
          name: 'Restorative Night Cream',
          category: 'Night Moisturizer',
          description: 'Nourishing overnight treatment',
          usage: 'Apply before bed',
          benefits: ['Repairs skin', 'Hydrates', 'Anti-aging'],
        );
    }
  }

  List<String> _generateTips(SkinAnalysis analysis) {
    List<String> tips = [];

    tips.add('Always patch test new products before full application');
    tips.add('Consistency is key - give products 4-6 weeks to show results');
    tips.add('Apply products from thinnest to thickest consistency');

    if (analysis.skinType == SkinType.sensitive || analysis.hasAllergies) {
      tips.add('Avoid fragrances and harsh ingredients');
      tips.add('Introduce new products one at a time');
    }

    if (analysis.skinType == SkinType.oily) {
      tips.add('Don\'t skip moisturizer - it helps balance oil production');
      tips.add('Blotting papers can help control shine throughout the day');
    }

    if (analysis.skinType == SkinType.dry) {
      tips.add('Use lukewarm water, hot water strips natural oils');
      tips.add('Apply moisturizer while skin is still damp');
      tips.add('Consider using a humidifier in dry climates');
    }

    if (analysis.concerns.contains('Aging')) {
      tips.add('Sunscreen is the #1 anti-aging product');
      tips.add('Get adequate sleep and stay hydrated');
      tips.add('Consider adding antioxidants to your diet');
    }

    if (analysis.concerns.contains('Acne')) {
      tips.add('Don\'t over-wash - it can worsen acne');
      tips.add('Avoid touching your face');
      tips.add('Change pillowcases regularly');
    }

    if (analysis.climateType == 'Humid') {
      tips.add('Use lighter formulations in humid weather');
      tips.add('Blot excess oil during the day');
    } else if (analysis.climateType == 'Dry') {
      tips.add('Layer hydrating products for extra moisture');
      tips.add('Use occlusive ingredients at night to lock in moisture');
    }

    tips.add('Stay hydrated and maintain a healthy diet');
    tips.add('Remove makeup before bed, every night');

    return tips;
  }

  SkinType analyzeSkinType(Map<String, dynamic> answers) {
    int dryScore = 0;
    int oilyScore = 0;
    int sensitiveScore = 0;

    // Question 1: How does your skin feel?
    switch (answers['skinFeel']) {
      case 'Tight and flaky':
        dryScore += 3;
        break;
      case 'Shiny and greasy':
        oilyScore += 3;
        break;
      case 'Comfortable':
        // Normal
        break;
      case 'Oily in T-zone, dry on cheeks':
        oilyScore += 1;
        dryScore += 1;
        break;
      case 'Irritated and red':
        sensitiveScore += 3;
        break;
    }

    // Question 2: Pore size
    switch (answers['poreSize']) {
      case 'Small/barely visible':
        dryScore += 2;
        break;
      case 'Large/visible':
        oilyScore += 2;
        break;
      case 'Medium':
        // Normal
        break;
      case 'Large in T-zone, small elsewhere':
        oilyScore += 1;
        dryScore += 1;
        break;
    }

    // Question 3: Skin reactions
    if (answers['reactions'] == true) {
      sensitiveScore += 3;
    }

    // Question 4: Makeup/sunscreen
    switch (answers['makeup']) {
      case 'Slides off':
        oilyScore += 2;
        break;
      case 'Cakes or emphasizes dry patches':
        dryScore += 2;
        break;
      case 'Causes irritation':
        sensitiveScore += 2;
        break;
      case 'Stays well':
        // Normal
        break;
    }

    // Determine skin type
    if (sensitiveScore >= 5) {
      return SkinType.sensitive;
    } else if (dryScore > 4 && oilyScore > 4) {
      return SkinType.combination;
    } else if (dryScore > oilyScore && dryScore > 4) {
      return SkinType.dry;
    } else if (oilyScore > dryScore && oilyScore > 4) {
      return SkinType.oily;
    } else {
      return SkinType.normal;
    }
  }
}
