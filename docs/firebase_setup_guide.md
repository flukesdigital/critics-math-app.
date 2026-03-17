
# 🔥 Firebase Authentication Setup Guide

To make the login work, you need to connect your project to Firebase. Follow these 3 easy steps:

### 1. Create a Firebase Project
1.  Go to the [Firebase Console](https://console.firebase.google.com/).
2.  Click **"Add Project"** and name it `critics-math`.
3.  Disable Google Analytics for now (to save time).

### 2. Enable Authentication
1.  In the left menu, click **Build** > **Authentication**.
2.  Click **Get Started**.
3.  In the **Sign-in method** tab:
    *   **Email/Password**: Click it, enable it, and save.
    *   **Google**: Click "Add new provider", choose Google, enable it. 
        *   Choose your email for the "Project support email".
        *   Click **Save**.

### 3. Connect your Android App
1.  On the Firebase Overview page, click the **Android** icon.
2.  **Package Name**: Enter exactly `com.criticsmath.critics_math`.
3.  Click **Register App**.
4.  **Download `google-services.json`**:
    *   Place this file into your project folder at: `d:\ANDROID APP\critics_math\android\app\google-services.json`.
5.  Click Next, Next, and you are done!

---

### 🔑 Important (Google Login)
For Google Login to work on a real phone, you must add your **SHA-1 Fingerprint** to the Firebase project settings. 
*   Run this command in your terminal to get the key:
    `keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android`
*   Copy the **SHA-1** and paste it into **Firebase Project Settings** > **Your Apps** > **Android App**.

**Once these steps are done, your users can successfully log in and sign up! 🚀**
