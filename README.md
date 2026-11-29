## Group information

- Group name: SalesMate
- Members and student numbers: 
 - Jozell Anthony Belandres - 202406365
 - John Michael C. Grana - 202402544
 - John Venmark Ocheda - 202402612
 - John Aldrin Oquindo - 202301877
- Contribution map: 
 - Jozell Anthony Belandres - Navigation
 - John Michael C. Grana - Version Control and Testing
 - John Venmark Ocheda - Community Profile
 - John Aldrin Oquindo - Campus Resources
- GitHub repository URL: (https://github.com/johnmichaelgrana/DCIT26_Finals_Practical_Laboratory)

## Project Setup and Run Instructions

### Prerequisites

Before running the application, ensure that the following are installed:

- Flutter SDK (3.16 or higher)
- Dart SDK (3.2 or higher, below 4.0)
- Android Studio and Android SDK
- Visual Studio Code with Flutter and Dart extensions
- Android emulator or physical Android device
- Stable internet connection

### Project Setup

1. Download and extract the project ZIP file or clone the GitHub repository.

2. Open the `campus_companion_finals` folder in Visual Studio Code.

3. Open the terminal and verify the Flutter installation:

   ```
   flutter doctor
   ```

4. If the Android platform files are missing, back up the existing source and test files before generating the platform configuration:
   
   ```
   flutter create --platforms=android .
   ```

5. Ensure that the following permission is declared in `android/app/src/main/AndroidManifest.xml`:
    
    ```
   <uses-permission android:name="android.permission.INTERNET" />
    ```
    
6. Install the required dependencies:
   
   ```
   flutter pub get
   ```

7. Analyze the source code for errors:

   ```
   flutter analyze
   ```

8. Run the automated tests:
   
   ```
   flutter test
   ```

### Running the Application

1. Start an Android emulator or connect a physical Android device with USB debugging enabled.

2. Verify that Flutter detects the device:
   
   ```
   flutter devices
   ```

3. Launch the application:
   
   ```
   flutter run
   ```

4. Once launched, the Campus Companion: Connected Campus Hub Home screen should appear.

### Note

An active internet connection is required to retrieve generated community profiles from the Random User API. Other features, including student information, campus resources, and navigation, are accessible offline.

