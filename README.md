# summitrack

A new Flutter project.

## Getting Started

## Getting Started

1. **Clone & install**
   ```bash
   git clone https://github.com/Quillboltcode/summitrack_flutter.git
   cd summitrack
   flutter pub get
   ```

2. **Generate drift code**
   ```bash
   dart run build_runner build
   ```

3. **Web-only: add WebAssembly support**  
   Download the **exact** artefacts that match your **locked** `sqlite3` version (see `pubspec.lock`):
   ```
   sqlite3  ➜  2.9.4   (example)
   ```
   - Go to https://github.com/simolus3/sqlite3.dart/releases/tag/sqlite3-**2.9.4**  
   - Save `sqlite3.wasm` and `drift_worker.js` into `web/`

   > ⚠️  Using files from a **different** release will cause  
   > `LinkError: WebAssembly.instantiate()` at runtime.

4. **Run**
   ```bash
   # mobile / desktop
   flutter run
   
   # web
   flutter build web
   flutter run -d chrome
   ```

The app will open an **in-memory** database on the first launch; tap “+” to insert a sample hike.
