import 'package:quick_recipe_app/models/recipe.dart';

class RecipeService {
  static final List<Recipe> _allRecipes = [

    // ── 1. Veggie Pasta (Kids · Veg) ────────────────────────────────
    Recipe(
      id: '1',
      name: 'Veggie Pasta',
      description: 'Colorful pasta loaded with garden vegetables in a creamy cheesy sauce – perfect for picky little eaters.',
      imageUrl: 'https://images.unsplash.com/photo-1621996346565-e3dbc646d9a9?w=600&q=80',
      ingredients: [
        '300 g penne pasta',
        '1 cup frozen peas',
        '1 medium carrot, diced',
        '½ cup sweet corn kernels',
        '2 tbsp unsalted butter',
        '1 cup whole milk',
        '½ cup shredded cheddar cheese',
        '¼ tsp garlic powder',
        'Salt and black pepper to taste',
        'Fresh parsley to garnish',
      ],
      steps: [
        'Bring a large pot of salted water to a boil. Add pasta and cook according to package directions (about 10 min). Reserve ½ cup pasta water, then drain.',
        'While pasta cooks, melt butter in a large skillet over medium heat. Add diced carrot and cook 4 minutes until slightly soft.',
        'Add corn and peas to the skillet. Cook 3 minutes, stirring occasionally.',
        'Pour in milk and sprinkle garlic powder. Bring to a gentle simmer and cook 2 minutes.',
        'Add drained pasta to the skillet and toss to coat. If the sauce seems too thick, add a splash of reserved pasta water.',
        'Remove from heat. Stir in cheddar cheese until melted and creamy.',
        'Season with salt and pepper, garnish with parsley, and serve immediately.',
      ],
      prepTime: 10,
      cookTime: 20,
      servings: 4,
      category: 'veg',
      ageGroup: 'kids',
      nutrients: Nutrients(calories: 350, protein: 12, carbs: 55, fat: 8, fiber: 4, sodium: 200),
      rating: 4.5,
      reviews: 45,
    ),

    // ── 2. Cheesy Vegetable Bake (Kids · Veg) ───────────────────────
    Recipe(
      id: '2',
      name: 'Cheesy Vegetable Bake',
      description: 'Tender broccoli and cauliflower blanketed under a golden, bubbling cheese sauce – a veggie dish kids actually ask for.',
      imageUrl: 'https://images.unsplash.com/photo-1568600891597-91e3d86a4f1c?w=600&q=80',
      ingredients: [
        '2 cups broccoli florets',
        '1 cup cauliflower florets',
        '1 cup shredded cheddar cheese',
        '½ cup whole milk',
        '2 tbsp unsalted butter',
        '1 tbsp all-purpose flour',
        '¼ tsp mustard powder',
        'Salt to taste',
        '2 tbsp breadcrumbs (for topping)',
      ],
      steps: [
        'Preheat oven to 190 °C (375 °F). Grease a medium baking dish.',
        'Blanch broccoli and cauliflower in boiling salted water for 3 minutes. Drain well and arrange in the baking dish.',
        'In a small saucepan, melt butter over medium heat. Whisk in flour and cook 1 minute to form a roux.',
        'Gradually pour in milk, whisking constantly. Simmer 2–3 minutes until thickened.',
        'Remove from heat. Stir in ¾ of the cheese and the mustard powder. Season with salt.',
        'Pour the cheese sauce evenly over the vegetables. Scatter remaining cheese and breadcrumbs on top.',
        'Bake 15 minutes until the top is golden and bubbling. Rest 5 minutes before serving.',
      ],
      prepTime: 15,
      cookTime: 15,
      servings: 4,
      category: 'veg',
      ageGroup: 'kids',
      nutrients: Nutrients(calories: 280, protein: 15, carbs: 18, fat: 16, fiber: 3, sodium: 350),
      rating: 4.3,
      reviews: 32,
    ),

    // ── 3. Mild Chicken Curry (Kids · Non-Veg) ──────────────────────
    Recipe(
      id: '3',
      name: 'Mild Chicken Curry',
      description: 'Tender chicken in a creamy, lightly spiced tomato gravy – gentle enough for kids, flavourful enough for adults.',
      imageUrl: 'https://images.unsplash.com/photo-1565557623262-b51c2513a641?w=600&q=80',
      ingredients: [
        '500 g boneless chicken breast, cut into 3 cm cubes',
        '1 large onion, finely chopped',
        '2 ripe tomatoes, chopped',
        '½ cup full-fat yogurt, whisked',
        '2 tbsp neutral oil',
        '1 tsp ginger-garlic paste',
        '½ tsp coriander powder',
        '¼ tsp cumin powder',
        '¼ tsp turmeric',
        'Salt to taste',
        'Fresh coriander leaves to garnish',
      ],
      steps: [
        'Heat oil in a heavy-bottomed pan over medium heat. Add onions and cook 8 minutes, stirring often, until golden.',
        'Add ginger-garlic paste and cook 1 minute until fragrant.',
        'Add chicken pieces. Sear 4–5 minutes until lightly browned on all sides.',
        'Stir in chopped tomatoes, coriander, cumin, and turmeric. Cook 5 minutes until tomatoes break down.',
        'Reduce heat to low. Add whisked yogurt one spoonful at a time, stirring between additions to prevent curdling.',
        'Cover and simmer 15 minutes until chicken is cooked through and the gravy thickens.',
        'Season with salt, garnish with fresh coriander, and serve with rice or soft roti.',
      ],
      prepTime: 15,
      cookTime: 25,
      servings: 4,
      category: 'non-veg',
      ageGroup: 'kids',
      nutrients: Nutrients(calories: 320, protein: 35, carbs: 12, fat: 12, fiber: 2, sodium: 300),
      rating: 4.4,
      reviews: 56,
    ),

    // ── 4. Soft Fish Fingers (Kids · Non-Veg) ───────────────────────
    Recipe(
      id: '4',
      name: 'Soft Fish Fingers',
      description: 'Crispy golden fish fingers with a flaky, moist interior – a crowd-pleasing kids classic made healthier at home.',
      imageUrl: 'https://images.unsplash.com/photo-1562802378-063ec186a863?w=600&q=80',
      ingredients: [
        '600 g white fish fillets (cod or tilapia)',
        '1 cup fine breadcrumbs',
        '2 large eggs, beaten',
        '½ cup all-purpose flour',
        '½ tsp garlic powder',
        '½ tsp paprika',
        'Salt and white pepper to taste',
        '3 tbsp oil for frying',
        'Lemon wedges and ketchup to serve',
      ],
      steps: [
        'Pat fish fillets completely dry with kitchen paper. Cut into fingers about 2 cm × 8 cm.',
        'Set up a breading station: flour (seasoned with salt, pepper, garlic powder) in one shallow dish, beaten eggs in a second, and breadcrumbs mixed with paprika in a third.',
        'Coat each fish finger in flour, shaking off excess. Dip in egg, then press firmly into breadcrumbs to coat all sides.',
        'Heat oil in a non-stick frying pan over medium heat. Test readiness with a crumb – it should sizzle immediately.',
        'Fry fish fingers in batches, 3–4 minutes per side, until deep golden and cooked through.',
        'Drain on a paper-towel-lined plate. Serve hot with lemon wedges and ketchup.',
      ],
      prepTime: 20,
      cookTime: 15,
      servings: 4,
      category: 'non-veg',
      ageGroup: 'kids',
      nutrients: Nutrients(calories: 280, protein: 28, carbs: 20, fat: 10, fiber: 1, sodium: 250),
      rating: 4.2,
      reviews: 38,
    ),

    // ── 5. Thai Green Curry (Teen · Veg) ────────────────────────────
    Recipe(
      id: '5',
      name: 'Thai Green Curry',
      description: 'Fragrant, coconut-rich Thai curry packed with vibrant vegetables – bold flavours that teens love.',
      imageUrl: 'https://images.unsplash.com/photo-1455619452474-d2be8b1e70cd?w=600&q=80',
      ingredients: [
        '2 tbsp green curry paste',
        '400 ml full-fat coconut milk',
        '1 zucchini, sliced',
        '1 cup broccoli florets',
        '1 red bell pepper, sliced',
        '1 onion, thinly sliced',
        '3 garlic cloves, minced',
        '2 tbsp soy sauce (or fish sauce for non-veg)',
        '1 tsp palm sugar or brown sugar',
        '1 tbsp lime juice',
        'Fresh Thai basil leaves',
        'Steamed jasmine rice to serve',
      ],
      steps: [
        'Heat a wok or deep frying pan over high heat. Add 2 tbsp of the coconut milk (the thick cream at the top of the can) and the curry paste. Stir-fry 2 minutes until very fragrant.',
        'Add onion and garlic. Cook 1 minute, stirring constantly.',
        'Pour in remaining coconut milk and ½ cup water. Bring to a boil.',
        'Add broccoli and bell pepper. Simmer 5 minutes.',
        'Add zucchini. Cook another 4 minutes until all vegetables are just tender.',
        'Season with soy sauce, sugar, and lime juice. Taste and adjust.',
        'Tear in Thai basil leaves. Serve immediately over steamed jasmine rice.',
      ],
      prepTime: 15,
      cookTime: 20,
      servings: 4,
      category: 'veg',
      ageGroup: 'teen',
      nutrients: Nutrients(calories: 280, protein: 8, carbs: 22, fat: 18, fiber: 5, sodium: 450),
      rating: 4.6,
      reviews: 72,
    ),

    // ── 6. Spicy Paneer Tikka (Teen · Veg) ──────────────────────────
    Recipe(
      id: '6',
      name: 'Spicy Paneer Tikka',
      description: 'Smoke-kissed paneer cubes marinated in a fiery yogurt masala – the ultimate teen party snack.',
      imageUrl: 'https://images.unsplash.com/photo-1567188040759-fb8a883dc6d8?w=600&q=80',
      ingredients: [
        '500 g paneer, cut into 3 cm cubes',
        '1 green bell pepper, cut into chunks',
        '1 red onion, cut into chunks',
        '1 cup thick yogurt',
        '2 tbsp Kashmiri red chilli paste',
        '1 tbsp ginger-garlic paste',
        '2 tbsp lemon juice',
        '1 tsp garam masala',
        '1 tsp cumin powder',
        '1 tsp chaat masala (for serving)',
        '2 tbsp oil',
        'Mint chutney to serve',
      ],
      steps: [
        'In a large bowl, whisk together yogurt, chilli paste, ginger-garlic paste, lemon juice, garam masala, cumin, and oil.',
        'Add paneer cubes, bell pepper, and onion. Toss to coat. Cover and marinate in the fridge for at least 30 minutes (up to 4 hours).',
        'Preheat oven grill to 220 °C (or heat a griddle pan over high heat). Line a baking tray with foil.',
        'Thread paneer, pepper, and onion alternately onto skewers.',
        'Place on the tray and grill 12–15 minutes, turning once halfway, until charred at the edges.',
        'Sprinkle with chaat masala and serve immediately with mint chutney and sliced onion rings.',
      ],
      prepTime: 35,
      cookTime: 15,
      servings: 4,
      category: 'veg',
      ageGroup: 'teen',
      nutrients: Nutrients(calories: 320, protein: 22, carbs: 10, fat: 22, fiber: 1, sodium: 380),
      rating: 4.7,
      reviews: 89,
    ),

    // ── 7. Tandoori Chicken (Teen · Non-Veg) ────────────────────────
    Recipe(
      id: '7',
      name: 'Tandoori Chicken',
      description: 'Deeply marinated, oven-roasted chicken with smoky charred edges – a classic that never gets old.',
      imageUrl: 'https://images.unsplash.com/photo-1599487488170-d11ec9c172f0?w=600&q=80',
      ingredients: [
        '800 g bone-in chicken pieces (legs and thighs)',
        '1 cup thick yogurt',
        '3 tbsp tandoori masala',
        '2 tbsp ginger-garlic paste',
        '3 tbsp lemon juice',
        '2 tbsp mustard oil (or vegetable oil)',
        '1 tsp red chilli powder',
        '1 tsp cumin powder',
        'Salt to taste',
        'Sliced onion and lemon wedges to serve',
      ],
      steps: [
        'Score the chicken pieces deeply with a sharp knife (3–4 cuts per piece) so the marinade penetrates.',
        'Mix yogurt, tandoori masala, ginger-garlic paste, lemon juice, oil, chilli, and cumin in a bowl. Season with salt.',
        'Rub marinade all over the chicken, pushing into the cuts. Cover and refrigerate at least 2 hours (overnight is best).',
        'Preheat oven to 220 °C (430 °F). Place chicken on a wire rack set over a foil-lined baking tray.',
        'Roast 25 minutes. Turn pieces over, brush with leftover marinade, and roast another 10 minutes.',
        'Switch to grill/broil mode for the final 3–5 minutes to get charred edges.',
        'Rest 5 minutes. Serve with sliced onion, lemon wedges, and mint chutney.',
      ],
      prepTime: 120,
      cookTime: 30,
      servings: 4,
      category: 'non-veg',
      ageGroup: 'teen',
      nutrients: Nutrients(calories: 380, protein: 45, carbs: 8, fat: 16, fiber: 0, sodium: 420),
      rating: 4.8,
      reviews: 156,
    ),

    // ── 8. Egg Fried Rice (Teen · Egg) ──────────────────────────────
    Recipe(
      id: '8',
      name: 'Egg Fried Rice',
      description: 'Smoky, savoury wok-tossed rice with silky scrambled eggs and crisp vegetables – ready in 20 minutes.',
      imageUrl: 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=600&q=80',
      ingredients: [
        '3 cups day-old cooked rice (cold)',
        '3 large eggs, beaten',
        '1 cup frozen peas and carrots, thawed',
        '3 spring onions, sliced',
        '3 garlic cloves, minced',
        '3 tbsp soy sauce',
        '1 tbsp oyster sauce',
        '1 tbsp sesame oil',
        '2 tbsp vegetable oil',
        'White pepper to taste',
      ],
      steps: [
        'Ensure rice is cold and separated (break up any lumps with your fingers). This is key to non-sticky fried rice.',
        'Heat vegetable oil in a wok or large non-stick pan over very high heat until smoking.',
        'Add garlic and stir-fry 20 seconds. Pour in beaten eggs and scramble gently until just set but still slightly runny.',
        'Add rice. Toss vigorously for 2–3 minutes, breaking up any clumps, until the rice is heated through and slightly toasted.',
        'Add vegetables and spring onions. Stir-fry 2 minutes.',
        'Pour in soy sauce and oyster sauce. Toss to combine well.',
        'Drizzle over sesame oil, season with white pepper, and serve immediately.',
      ],
      prepTime: 10,
      cookTime: 10,
      servings: 4,
      category: 'egg',
      ageGroup: 'teen',
      nutrients: Nutrients(calories: 340, protein: 12, carbs: 48, fat: 10, fiber: 3, sodium: 500),
      rating: 4.4,
      reviews: 92,
    ),

    // ── 9. Mushroom Risotto (Adult · Veg) ───────────────────────────
    Recipe(
      id: '9',
      name: 'Mushroom Risotto',
      description: 'Luxuriously creamy Italian risotto with earthy mixed mushrooms, white wine, and aged Parmesan.',
      imageUrl: 'https://images.unsplash.com/photo-1476124369491-e7addf5db371?w=600&q=80',
      ingredients: [
        '300 g arborio rice',
        '400 g mixed mushrooms (cremini, shiitake, portobello), sliced',
        '1 litre hot vegetable stock',
        '1 onion, finely diced',
        '3 garlic cloves, minced',
        '150 ml dry white wine',
        '80 g Parmesan cheese, finely grated',
        '3 tbsp unsalted butter, divided',
        '2 tbsp olive oil',
        'Fresh thyme sprigs',
        'Salt and black pepper',
        'Fresh parsley to finish',
      ],
      steps: [
        'Keep vegetable stock hot in a separate saucepan over low heat.',
        'Heat 1 tbsp butter and oil in a wide, heavy pan. Sauté mushrooms over high heat 5–6 minutes until golden. Season, add thyme, set aside.',
        'In the same pan, melt another tbsp butter over medium heat. Soften onion 4 minutes. Add garlic, cook 1 minute.',
        'Add arborio rice. Stir to coat in butter and toast for 2 minutes until the edges look translucent.',
        'Pour in wine. Stir constantly until fully absorbed.',
        'Add hot stock one ladleful at a time, stirring continuously and waiting until each addition is absorbed before adding the next. This takes about 18–20 minutes.',
        'When rice is al dente and the risotto is creamy and flowing, remove from heat.',
        'Fold in remaining butter, Parmesan, and the sautéed mushrooms. Cover and rest 2 minutes.',
        'Serve in warm bowls, garnished with parsley and extra Parmesan.',
      ],
      prepTime: 20,
      cookTime: 25,
      servings: 4,
      category: 'veg',
      ageGroup: 'adult',
      nutrients: Nutrients(calories: 420, protein: 14, carbs: 58, fat: 14, fiber: 3, sodium: 350),
      rating: 4.7,
      reviews: 128,
    ),

    // ── 10. Quinoa Buddha Bowl (Adult · Veg) ────────────────────────
    Recipe(
      id: '10',
      name: 'Quinoa Buddha Bowl',
      description: 'A nourishing bowl of tri-colour quinoa, roasted vegetables, creamy avocado, and tahini dressing.',
      imageUrl: 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=600&q=80',
      ingredients: [
        '1 cup tri-colour quinoa, rinsed',
        '1 medium sweet potato, cubed',
        '1 cup chickpeas, drained and rinsed',
        '1 avocado, sliced',
        '2 cups baby spinach',
        '½ cucumber, sliced',
        '2 tbsp olive oil',
        '1 tsp smoked paprika',
        '3 tbsp tahini',
        '2 tbsp lemon juice',
        '1 garlic clove, grated',
        '2–3 tbsp warm water',
        'Salt and pepper to taste',
        'Sesame seeds to garnish',
      ],
      steps: [
        'Preheat oven to 200 °C (400 °F). Toss sweet potato and chickpeas with olive oil and paprika. Spread on a baking tray and roast 25 minutes until golden.',
        'Meanwhile, cook quinoa: combine with 2 cups water and a pinch of salt. Bring to a boil, cover, and simmer 15 minutes. Fluff with a fork.',
        'Make tahini dressing: whisk together tahini, lemon juice, garlic, and warm water until smooth and pourable. Season with salt.',
        'Divide spinach between two bowls as the base.',
        'Top each bowl with quinoa, roasted sweet potato and chickpeas, avocado slices, and cucumber.',
        'Drizzle generously with tahini dressing. Scatter sesame seeds on top. Serve immediately.',
      ],
      prepTime: 25,
      cookTime: 30,
      servings: 2,
      category: 'veg',
      ageGroup: 'adult',
      nutrients: Nutrients(calories: 480, protein: 16, carbs: 52, fat: 22, fiber: 12, sodium: 280),
      rating: 4.6,
      reviews: 104,
    ),

    // ── 11. Pan-Seared Salmon (Adult · Non-Veg) ─────────────────────
    Recipe(
      id: '11',
      name: 'Pan-Seared Salmon',
      description: 'Restaurant-quality crispy-skinned salmon finished in fragrant herb butter – on the table in 20 minutes.',
      imageUrl: 'https://images.unsplash.com/photo-1467003909585-2f8a72700288?w=600&q=80',
      ingredients: [
        '4 salmon fillets (about 150 g each), skin on',
        '2 tbsp olive oil',
        '3 tbsp unsalted butter',
        '3 garlic cloves, lightly crushed',
        '4 sprigs fresh thyme',
        '2 sprigs fresh rosemary',
        '1 lemon (zest + wedges to serve)',
        'Flaky sea salt and cracked black pepper',
        'Steamed asparagus or green beans to serve',
      ],
      steps: [
        'Remove salmon from the fridge 15 minutes before cooking. Pat completely dry. Season generously on both sides with salt and pepper.',
        'Heat olive oil in a heavy stainless-steel or cast-iron skillet over high heat until shimmering.',
        'Place salmon skin-side down. Press gently with a spatula for 10 seconds to prevent curling. Cook undisturbed 4 minutes until the skin is deeply golden and crispy.',
        'Flip fillets. Reduce heat to medium. Add butter, garlic, thyme, and rosemary to the pan.',
        'As the butter melts and foams, tilt the pan slightly and use a spoon to continuously baste the salmon with the fragrant butter for 2–3 minutes.',
        'Salmon is done when it flakes easily and the flesh is opaque halfway through (slightly translucent in the very centre is ideal).',
        'Transfer to plates. Finish with lemon zest and a squeeze of juice. Serve with greens.',
      ],
      prepTime: 10,
      cookTime: 10,
      servings: 4,
      category: 'non-veg',
      ageGroup: 'adult',
      nutrients: Nutrients(calories: 420, protein: 42, carbs: 2, fat: 26, fiber: 0, sodium: 280),
      rating: 4.8,
      reviews: 176,
    ),

    // ── 12. Beef Stew (Adult · Non-Veg) ─────────────────────────────
    Recipe(
      id: '12',
      name: 'Hearty Beef Stew',
      description: 'Slow-braised beef chuck with root vegetables in a rich red-wine gravy – the ultimate cold-weather comfort dish.',
      imageUrl: 'https://images.unsplash.com/photo-1547592180-85f173990554?w=600&q=80',
      ingredients: [
        '800 g beef chuck, cut into 4 cm cubes',
        '3 medium carrots, cut into chunks',
        '3 Yukon gold potatoes, quartered',
        '2 celery stalks, sliced',
        '1 large onion, diced',
        '4 garlic cloves, minced',
        '2 tbsp tomato paste',
        '200 ml red wine',
        '500 ml beef stock',
        '2 bay leaves',
        '1 tsp fresh thyme leaves',
        '2 tbsp plain flour',
        '2 tbsp olive oil',
        'Salt and black pepper',
        'Crusty bread to serve',
      ],
      steps: [
        'Pat beef dry and season well. Heat oil in a large Dutch oven over high heat. Brown beef in batches (do not crowd the pan), about 3–4 minutes per side. Set aside.',
        'Reduce heat to medium. Sauté onion and celery 4 minutes. Add garlic and cook 1 minute.',
        'Add tomato paste. Cook, stirring, for 2 minutes until it darkens slightly.',
        'Sprinkle flour over the vegetables and stir to coat. Cook 1 minute.',
        'Pour in red wine. Scrape up all the browned bits from the bottom – this is all flavour.',
        'Return beef to the pot. Add stock, bay leaves, and thyme. Bring to a boil.',
        'Cover and simmer over very low heat for 1.5–2 hours, until beef is completely tender.',
        'Add carrots and potatoes. Cover and cook another 25–30 minutes until vegetables are soft.',
        'Discard bay leaves. Taste and adjust seasoning. Serve hot with crusty bread.',
      ],
      prepTime: 20,
      cookTime: 120,
      servings: 6,
      category: 'non-veg',
      ageGroup: 'adult',
      nutrients: Nutrients(calories: 480, protein: 38, carbs: 35, fat: 18, fiber: 5, sodium: 420),
      rating: 4.7,
      reviews: 142,
    ),

    // ── 13. Soft Lentil Soup (Senior · Veg) ─────────────────────────
    Recipe(
      id: '13',
      name: 'Soft Lentil Soup',
      description: 'A soothing, easy-to-digest red lentil soup with gentle spices – nourishing and light for seniors.',
      imageUrl: 'https://images.unsplash.com/photo-1547592166-23ac45744acd?w=600&q=80',
      ingredients: [
        '1 cup red lentils, rinsed',
        '6 cups low-sodium vegetable stock',
        '1 small onion, diced',
        '2 medium carrots, diced',
        '2 celery stalks, diced',
        '2 garlic cloves, minced',
        '1 tsp ground cumin',
        '½ tsp ground turmeric',
        '1 tbsp olive oil',
        'Salt and pepper to taste',
        '1 tbsp lemon juice',
        'Fresh parsley to garnish',
      ],
      steps: [
        'Heat olive oil in a large pot over medium heat. Add onion, carrots, and celery. Cook 6 minutes, stirring occasionally, until softened.',
        'Add garlic, cumin, and turmeric. Cook 1 minute until fragrant.',
        'Add rinsed lentils and vegetable stock. Stir to combine. Bring to a boil.',
        'Reduce heat, cover, and simmer 25 minutes, stirring occasionally, until lentils are completely soft.',
        'Remove from heat. Use an immersion blender to partially blend the soup to a creamy but slightly chunky consistency. (Or blend half in a regular blender.)',
        'Stir in lemon juice. Season carefully with a small amount of salt and pepper.',
        'Serve warm garnished with fresh parsley. The soup keeps well refrigerated for 4 days.',
      ],
      prepTime: 15,
      cookTime: 30,
      servings: 6,
      category: 'veg',
      ageGroup: 'senior',
      nutrients: Nutrients(calories: 220, protein: 15, carbs: 35, fat: 2, fiber: 8, sodium: 180),
      rating: 4.5,
      reviews: 68,
    ),

    // ── 14. Soft Baked Chicken Breast (Senior · Non-Veg) ────────────
    Recipe(
      id: '14',
      name: 'Soft Baked Chicken Breast',
      description: 'Juicy, tender oven-baked chicken with mild herbs and olive oil – easy to chew and digest, high in protein.',
      imageUrl: 'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?w=600&q=80',
      ingredients: [
        '600 g boneless, skinless chicken breast',
        '2 tbsp extra-virgin olive oil',
        '1 lemon (juice and zest)',
        '2 garlic cloves, minced',
        '1 tsp dried thyme',
        '½ tsp dried rosemary',
        'Salt and pepper (use sparingly)',
        'Steamed soft vegetables and mashed potato to serve',
      ],
      steps: [
        'Preheat oven to 190 °C (375 °F). Take chicken out of the fridge 20 minutes before cooking.',
        'If breasts are thick, gently pound to an even 2 cm thickness with a rolling pin covered in clingfilm. This ensures even cooking and keeps the meat tender.',
        'Mix olive oil, lemon juice, zest, garlic, thyme, and rosemary in a small bowl.',
        'Place chicken in a baking dish. Spoon marinade over and rub all over. Season lightly with salt and pepper.',
        'Bake uncovered 22–25 minutes until the thickest part registers 74 °C (165 °F) on a thermometer.',
        'Remove from oven, tent loosely with foil, and rest for 5 minutes – this keeps the juices in the meat.',
        'Slice thinly across the grain and serve with steamed vegetables and mashed potato.',
      ],
      prepTime: 10,
      cookTime: 30,
      servings: 4,
      category: 'non-veg',
      ageGroup: 'senior',
      nutrients: Nutrients(calories: 280, protein: 40, carbs: 2, fat: 12, fiber: 0, sodium: 220),
      rating: 4.6,
      reviews: 85,
    ),
  ];

  static List<Recipe> getAllRecipes() => _allRecipes;

  static List<Recipe> filterRecipes({
    String? category,
    String? ageGroup,
    String? searchQuery,
    int? maxTotalMinutes,
  }) {
    List<Recipe> filtered = List.from(_allRecipes);

    if (category != null && category != 'all') {
      filtered = filtered.where((r) => r.category == category).toList();
    }
    if (ageGroup != null && ageGroup != 'all') {
      filtered = filtered.where((r) => r.ageGroup == ageGroup).toList();
    }
    if (searchQuery != null && searchQuery.isNotEmpty) {
      final q = searchQuery.toLowerCase();
      filtered = filtered
          .where((r) =>
              r.name.toLowerCase().contains(q) ||
              r.description.toLowerCase().contains(q))
          .toList();
    }
    if (maxTotalMinutes != null) {
      filtered = filtered
          .where((r) => (r.prepTime + r.cookTime) <= maxTotalMinutes)
          .toList();
    }
    return filtered;
  }

  static Recipe? getRecipeById(String id) {
    try {
      return _allRecipes.firstWhere((r) => r.id == id);
    } catch (_) {
      return null;
    }
  }

  static void addUserRecipe(Recipe recipe) {
    _allRecipes.add(recipe);
  }
}
