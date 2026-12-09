import Foundation

enum WindowsVersion: String, CaseIterable, Identifiable, Codable {
    case windows11 = "Windows 11"
    case windows10 = "Windows 10"

    var id: String { rawValue }
}

struct VMConfiguration: Codable {
    var windowsVersion: WindowsVersion
    var memoryMiB: Int
    /// Maximum virtual disk capacity, intended to grow on demand.
    var diskSizeGiB: Int

    static func recommended(for version: WindowsVersion) -> VMConfiguration {
        switch version {
        case .windows11:
            return VMConfiguration(windowsVersion: version, memoryMiB: 4096, diskSizeGiB: 25)
        case .windows10:
            return VMConfiguration(windowsVersion: version, memoryMiB: 3072, diskSizeGiB: 25)
        }
    }
}
