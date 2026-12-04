import AppIntents
import Foundation

// App Intent that hands the Shortcuts app today's Vi wallpaper as a ready file.
// iOS apps cannot set the wallpaper themselves, so a one-time Shortcuts
// automation ("Get Vi wallpaper" → "Set Wallpaper → Lock Screen") applies it.
// This intent must never render anything: it only returns the file the Dart
// side already wrote to <Documents>/wallpapers/YYYY-MM-DD.png.
//
// NOTE: this file still has to be added to the Runner target in Xcode (it is not
// in project.pbxproj yet). Requires the iOS 16 deployment target, which is set.

@available(iOS 16.0, *)
struct GetViWallpaperIntent: AppIntent {
  static var title: LocalizedStringResource = "Get Vi wallpaper"
  static var description = IntentDescription("Returns today's Vi lock-screen image.")

  // The whole point is to run silently in the background.
  static var openAppWhenRun = false

  func perform() async throws -> some IntentResult & ReturnsValue<IntentFile> {
    let url = try ViWallpaperFiles.todayOrNewest()
    let file = IntentFile(fileURL: url, filename: url.lastPathComponent)
    return .result(value: file)
  }
}

@available(iOS 16.0, *)
struct ViShortcuts: AppShortcutsProvider {
  static var appShortcuts: [AppShortcut] {
    AppShortcut(
      intent: GetViWallpaperIntent(),
      phrases: ["Get \(.applicationName) wallpaper"],
      shortTitle: "Get Vi wallpaper",
      systemImageName: "photo.on.rectangle"
    )
  }
}

enum ViWallpaperError: Error {
  case noImage
}

enum ViWallpaperFiles {
  static func wallpapersDirectory() -> URL {
    let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    return docs.appendingPathComponent("wallpapers", isDirectory: true)
  }

  /// Today's file when it exists, otherwise the most recent image (filenames
  /// sort chronologically), otherwise throws so the Shortcut can report it.
  static func todayOrNewest() throws -> URL {
    let fileManager = FileManager.default
    let directory = wallpapersDirectory()

    let formatter = DateFormatter()
    formatter.dateFormat = "yyyy-MM-dd"
    formatter.timeZone = TimeZone.current
    let todayURL = directory.appendingPathComponent(formatter.string(from: Date()) + ".png")
    if fileManager.fileExists(atPath: todayURL.path) {
      return todayURL
    }

    let pngs =
      (try? fileManager.contentsOfDirectory(at: directory, includingPropertiesForKeys: nil))?
      .filter { $0.pathExtension == "png" }
      .sorted { $0.lastPathComponent > $1.lastPathComponent } ?? []
    if let newest = pngs.first {
      return newest
    }

    throw ViWallpaperError.noImage
  }
}
