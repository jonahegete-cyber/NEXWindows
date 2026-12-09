import Foundation

enum VirtualDiskStoreError: LocalizedError {
    case insufficientSpace(required: String, available: String)
    case createFailed(String)

    var errorDescription: String? {
        switch self {
        case .insufficientSpace(let required, let available):
            return "Nicht genug freier iPhone-Speicher. Benötigt werden mindestens \(required), verfügbar sind \(available)."
        case .createFailed(let reason):
            return "Die virtuelle Festplatte konnte nicht vorbereitet werden: \(reason)"
        }
    }
}

/// Creates a sparse raw disk container with a 25 GiB logical maximum.
/// This is storage scaffolding only; QEMU must attach and format it before Windows can use it.
enum VirtualDiskStore {
    static let maximumSizeGiB = 25

    static func createDisk(maxSizeGiB: Int) async throws -> URL {
        try await Task.detached(priority: .userInitiated) {
            let sizeGiB = min(max(maxSizeGiB, 1), maximumSizeGiB)
            let bytes = UInt64(sizeGiB) * 1024 * 1024 * 1024
            let manager = FileManager.default
            let support = try manager.url(for: .applicationSupportDirectory, in: .userDomainMask, appropriateFor: nil, create: true)
            let folder = support.appendingPathComponent("NEXWindows/Disks", isDirectory: true)
            try manager.createDirectory(at: folder, withIntermediateDirectories: true)
            let destination = folder.appendingPathComponent("windows.raw")

            if manager.fileExists(atPath: destination.path) {
                return destination
            }

            let values = try support.resourceValues(forKeys: [.volumeAvailableCapacityForImportantUsageKey])
            let available = max(0, values.volumeAvailableCapacityForImportantUsage ?? 0)
            let minimumHeadroom: Int64 = 2 * 1024 * 1024 * 1024
            let formatter = ByteCountFormatter()
            formatter.countStyle = .file
            guard available >= minimumHeadroom else {
                throw VirtualDiskStoreError.insufficientSpace(required: formatter.string(fromByteCount: minimumHeadroom), available: formatter.string(fromByteCount: available))
            }

            do {
                guard manager.createFile(atPath: destination.path, contents: nil) else {
                    throw VirtualDiskStoreError.createFailed("Datei konnte nicht angelegt werden.")
                }
                let handle = try FileHandle(forWritingTo: destination)
                try handle.truncate(atOffset: bytes)
                try handle.close()
                return destination
            } catch {
                try? manager.removeItem(at: destination)
                throw VirtualDiskStoreError.createFailed(error.localizedDescription)
            }
        }.value
    }

    static func existingDiskURL() -> URL? {
        guard let support = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask).first else { return nil }
        let url = support.appendingPathComponent("NEXWindows/Disks/windows.raw")
        return FileManager.default.fileExists(atPath: url.path) ? url : nil
    }
}
