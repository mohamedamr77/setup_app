import 'dart:convert';
import 'dart:io';

void main() {
  final file = File('setup.json');
  if (!file.existsSync()) {
    print("❌ setup.json not found!");
    return;
  }

  final jsonData = jsonDecode(file.readAsStringSync());

  // إنشاء المجلدات
  for (var folder in jsonData['folders']) {
    Directory(folder).createSync(recursive: true);
    print("📁 Created folder: $folder");
  }

  // إنشاء الملفات
  jsonData['files'].forEach((path, content) {
    File(path).writeAsStringSync(content);
    print("📄 Created file: $path");
  });

  // تحديد مسار Flutter حسب النظام
  String flutterCommand;
  if (Platform.isWindows) {
    flutterCommand = "C:\\\\src\\\\flutter\\\\bin\\\\flutter.bat"; // غيره حسب مكان تثبيت Flutter عندك
  } else {
    flutterCommand = "flutter"; // في Mac/Linux يكفي استدعاء flutter مباشرة
  }

  // تثبيت الحزم العادية
  final packages = jsonData['packages'] as List? ?? [];
  if (packages.isNotEmpty) {
    print("📦 Installing packages...");
    try {
      final result = Process.runSync(flutterCommand, ['pub', 'add', ...packages]);

      if (result.exitCode == 0) {
        print("✅ Packages installed successfully!");
      } else {
        print("❌ Failed to install packages. Error:\n${result.stderr}");
      }
    } catch (e) {
      print("❌ Flutter command not found. تأكد إن Flutter مضاف للـ PATH.");
    }
  } else {
    print("⚠️ No packages to install.");
  }

  // تثبيت dev_dependencies
  final devPackages = jsonData['dev_packages'] as List? ?? [];
  if (devPackages.isNotEmpty) {
    print("🛠️ Installing dev_dependencies...");
    try {
      final result = Process.runSync(flutterCommand, ['pub', 'add', '--dev', ...devPackages]);

      if (result.exitCode == 0) {
        print("✅ Dev dependencies installed successfully!");
      } else {
        print("❌ Failed to install dev dependencies. Error:\n${result.stderr}");
      }
    } catch (e) {
      print("❌ Flutter command not found. تأكد إن Flutter مضاف للـ PATH.");
    }
  } else {
    print("⚠️ No dev_dependencies to install.");
  }

  print("\n🎉 Setup Complete!");
}