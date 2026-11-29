import 'package:firebase_auth/firebase_auth.dart' as firebase;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:quick_recipe_app/models/user.dart';

class AuthService {
  static final firebase.FirebaseAuth _auth =
      firebase.FirebaseAuth.instance;

  static final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  static Future<void> initialize() async {}

  static Future<bool> isFirstTimeUser() async {
    return _auth.currentUser == null;
  }

  static Future<bool> register(
    String name,
    String email,
    String password,
  ) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = User(
        id: credential.user!.uid,
        name: name,
        email: email,
        favoriteRecipeIds: [],
      );

      await _firestore
          .collection('users')
          .doc(credential.user!.uid)
          .set(user.toJson());

      return true;
    } on firebase.FirebaseAuthException {
      return false;
    }
  }

  static Future<bool> login(
    String email,
    String password,
  ) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return true;
    } on firebase.FirebaseAuthException {
      return false;
    }
  }

  static Future<User?> getCurrentUser() async {
    final firebaseUser = _auth.currentUser;

    if (firebaseUser == null) {
      return null;
    }

    final doc = await _firestore
        .collection('users')
        .doc(firebaseUser.uid)
        .get();

    if (!doc.exists) {
      return null;
    }

    return User.fromJson(doc.data()!);
  }

  static Future<void> logout() async {
    await _auth.signOut();
  }

  static Future<bool> isLoggedIn() async {
    return _auth.currentUser != null;
  }

  static Future<void> updateUser(User user) async {
    await _firestore
        .collection('users')
        .doc(user.id)
        .update(user.toJson());
  }

  static Future<void> addFavoriteRecipe(String recipeId) async {
    final user = await getCurrentUser();

    if (user == null) return;

    final favorites = List<String>.from(user.favoriteRecipeIds);

    if (!favorites.contains(recipeId)) {
      favorites.add(recipeId);
    }

    await updateUser(
      user.copyWith(
        favoriteRecipeIds: favorites,
      ),
    );
  }

  static Future<void> removeFavoriteRecipe(String recipeId) async {
    final user = await getCurrentUser();

    if (user == null) return;

    final favorites = List<String>.from(user.favoriteRecipeIds);

    favorites.remove(recipeId);

    await updateUser(
      user.copyWith(
        favoriteRecipeIds: favorites,
      ),
    );
  }

  static Future<bool> isFavorited(String recipeId) async {
    final user = await getCurrentUser();

    if (user == null) return false;

    return user.favoriteRecipeIds.contains(recipeId);
  }
}