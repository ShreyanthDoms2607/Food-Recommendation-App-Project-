import 'package:flutter/material.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
class AddRecipeScreen extends StatefulWidget {
  const AddRecipeScreen({Key? key}) : super(key: key);

  @override
  State<AddRecipeScreen> createState() => _AddRecipeScreenState();
}

class _AddRecipeScreenState extends State<AddRecipeScreen> {
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _imageUrlController = TextEditingController();
  final _ingredientsController = TextEditingController();
  final _stepsController = TextEditingController();
  final _prepTimeController = TextEditingController();
  final _cookTimeController = TextEditingController();
  final _servingsController = TextEditingController();
  final _caloriesController = TextEditingController();
  final _proteinController = TextEditingController();
  final _carbsController = TextEditingController();
  final _fatController = TextEditingController();
  final _fiberController = TextEditingController();
  final _sodiumController = TextEditingController();

  String _selectedCategory = 'veg';
  String _selectedAgeGroup = 'adult';
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _imageUrlController.dispose();
    _ingredientsController.dispose();
    _stepsController.dispose();
    _prepTimeController.dispose();
    _cookTimeController.dispose();
    _servingsController.dispose();
    _caloriesController.dispose();
    _proteinController.dispose();
    _carbsController.dispose();
    _fatController.dispose();
    _fiberController.dispose();
    _sodiumController.dispose();
    super.dispose();
  }

  Future<void> _addRecipe() async {
    if (_nameController.text.isEmpty ||
        _descriptionController.text.isEmpty ||
        _ingredientsController.text.isEmpty ||
        _stepsController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all required fields')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final ingredients = _ingredientsController.text
          .split('\n')
          .where((e) => e.trim().isNotEmpty)
          .toList();
      final steps = _stepsController.text
          .split('\n')
          .where((e) => e.trim().isNotEmpty)
          .toList();

      

      await FirebaseFirestore.instance.collection('recipe_requests').add({
  'userId': FirebaseAuth.instance.currentUser?.uid,
  'userEmail': FirebaseAuth.instance.currentUser?.email,
  'recipeName': _nameController.text,
  'description': _descriptionController.text,
  'category': _selectedCategory,
  'ageGroup': _selectedAgeGroup,
  'imageUrl': _imageUrlController.text,
  'ingredients': ingredients,
  'steps': steps,
  'prepTime': int.tryParse(_prepTimeController.text) ?? 10,
  'cookTime': int.tryParse(_cookTimeController.text) ?? 20,
  'servings': int.tryParse(_servingsController.text) ?? 4,

  // Nutrition fields
  'calories': double.tryParse(_caloriesController.text) ?? 300,
  'protein': double.tryParse(_proteinController.text) ?? 15,
  'carbs': double.tryParse(_carbsController.text) ?? 40,
  'fat': double.tryParse(_fatController.text) ?? 10,
  'fiber': double.tryParse(_fiberController.text) ?? 5,
  'sodium': double.tryParse(_sodiumController.text) ?? 300,

  'status': 'pending',
  'createdAt': FieldValue.serverTimestamp(),
});

      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Recipe added successfully')),
        );
        Navigator.of(context).pop();
      }
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error adding recipe: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: const Text('Add New Recipe'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Basic Information Section
            const Text(
              'Basic Information',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildTextField(
              controller: _nameController,
              label: 'Recipe Name',
              hint: 'Enter recipe name',
            ),
            const SizedBox(height: 12),
            _buildTextField(
              controller: _descriptionController,
              label: 'Description',
              hint: 'Brief description of the recipe',
              maxLines: 3,
            ),
            const SizedBox(height: 12),
            _buildTextField(
              controller: _imageUrlController,
              label: 'Image URL (optional)',
              hint: 'https://example.com/image.jpg',
            ),
            const SizedBox(height: 20),

            // Category and Age Group
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Category',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      DropdownButton<String>(
                        isExpanded: true,
                        value: _selectedCategory,
                        items: const [
                          DropdownMenuItem(value: 'veg', child: Text('Vegetarian')),
                          DropdownMenuItem(
                              value: 'non-veg', child: Text('Non-Vegetarian')),
                          DropdownMenuItem(value: 'egg', child: Text('Egg')),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => _selectedCategory = value);
                          }
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Age Group',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      DropdownButton<String>(
                        isExpanded: true,
                        value: _selectedAgeGroup,
                        items: const [
                          DropdownMenuItem(value: 'kids', child: Text('Kids')),
                          DropdownMenuItem(value: 'teen', child: Text('Teen')),
                          DropdownMenuItem(value: 'adult', child: Text('Adult')),
                          DropdownMenuItem(value: 'senior', child: Text('Senior')),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => _selectedAgeGroup = value);
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Cooking Time
            const Text(
              'Cooking Information',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildTextField(
                    controller: _prepTimeController,
                    label: 'Prep Time (min)',
                    hint: '10',
                    isNumber: true,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildTextField(
                    controller: _cookTimeController,
                    label: 'Cook Time (min)',
                    hint: '20',
                    isNumber: true,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildTextField(
                    controller: _servingsController,
                    label: 'Servings',
                    hint: '4',
                    isNumber: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Ingredients
            const Text(
              'Ingredients',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Enter each ingredient on a new line',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 8),
            TextFormField(
  controller: _ingredientsController,
  keyboardType: TextInputType.multiline,
  textInputAction: TextInputAction.newline,
  minLines: 5,
  maxLines: null,
),
            const SizedBox(height: 20),

            // Steps
            const Text(
              'Cooking Steps',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Enter each step on a new line',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 8),
            TextFormField(
  controller: _stepsController,
  keyboardType: TextInputType.multiline,
  textInputAction: TextInputAction.newline,
  minLines: 2,
  maxLines: null,
),
            const SizedBox(height: 20),

            // Nutritional Information
            const Text(
              'Nutritional Information (per serving)',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              childAspectRatio: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: [
                _buildTextField(
                  controller: _caloriesController,
                  label: 'Calories',
                  hint: '300',
                  isNumber: true,
                ),
                _buildTextField(
                  controller: _proteinController,
                  label: 'Protein (g)',
                  hint: '15',
                  isNumber: true,
                ),
                _buildTextField(
                  controller: _carbsController,
                  label: 'Carbs (g)',
                  hint: '40',
                  isNumber: true,
                ),
                _buildTextField(
                  controller: _fatController,
                  label: 'Fat (g)',
                  hint: '10',
                  isNumber: true,
                ),
                _buildTextField(
                  controller: _fiberController,
                  label: 'Fiber (g)',
                  hint: '5',
                  isNumber: true,
                ),
                _buildTextField(
                  controller: _sodiumController,
                  label: 'Sodium (mg)',
                  hint: '300',
                  isNumber: true,
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Add Recipe Button
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _addRecipe,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                ),
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Text(
                        'Add Recipe',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    int maxLines = 1,
    bool isNumber = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: isNumber ? TextInputType.number : TextInputType.text,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ],
    );
  }
}
