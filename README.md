*Social Media Clone Ziya*

A Flutter-based social media app clone using Firebase for authentication and Firestore for data storage, and Cloudinary for image uploads.

Features

User Authentication: Sign up, login, logout with Firebase Auth

Add Post: Upload images with captions to Cloudinary and save posts to Firestore

Feed: View posts from all users with like functionality

Dark Theme: Modern dark UI with gradient app bars

Persistent Session: User session saved using SharedPreferences

Screens

1.Login Screen: Users log in using email/password

2.Sign Up Screen: Create a new account

3.Feed Screen: Browse posts from all users

4.Add Post Screen: Pick image from gallery, add caption, and post

5.Post Tile: Double-tap to like with animation and show number of likes

Setup
1. Clone the repository
git clone https://github.com/Adhithyan69/social_media_clone_ziya.git
cd <REPO>

2. Install dependencies
flutter pub get

3. Firebase Setup

Enable Email/Password authentication in Firebase Console

Create a Firestore database with a posts collection

4. Cloudinary Setup

Create a Cloudinary account

Add Cloud Name, API Key, API Secret in lib/constants/TextConstants.dart:

class TextConstants  {
  static const cloudinaryCloudName = "YOUR_CLOUD_NAME";
  static const cloudinaryApiKey = "YOUR_API_KEY";
  static const cloudinaryApiSecret = "YOUR_API_SECRET";
}


Make sure secrets.dart is in .gitignore to avoid leaking credentials.

5. Run the app
flutter run

Folder Structure
lib/
├── constants/

│   ├── secrets.dart

│   └── text_constants.dart

├── models/

│   └── post.dart

├── screens/

│   ├── add_post_screen.dart

│   ├── feed_screen.dart

│   ├── login_screen.dart

│   └── signup_screen.dart

├── services/

│   ├── auth_service.dart

│   ├── cloudinary_service.dart

│   ├── firestore_service.dart

│   └── session_service.dart

├── view_models/

│   ├── addpost_viewmodel.dart

│   ├── auth_viewmodel.dart

│   └── feed_viewmodel.dart

└── widgets/
    └── post_tile.dart

Notes

>Secrets & Config: Keep Firebase and Cloudinary keys private

>Dark Theme: All screens support a modern dark theme

>Likes: Users can double-tap a post image to like it with animation
