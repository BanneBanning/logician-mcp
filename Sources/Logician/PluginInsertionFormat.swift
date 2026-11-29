import Foundation

enum PluginInsertionFormat {
    static func useMenu(format: String?, allowMouse: Bool) throws -> Bool {
        guard let format else { return false }
        guard !format.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            throw LogicianError.invalidArguments("format must not be empty")
        }
        guard allowMouse else {
            throw LogicianError.invalidArguments(
                "An explicit plug-in format requires allow_mouse: true for the insert menu."
                    + " The MCU browser cannot enforce Stereo versus Dual Mono. Nothing was written."
            )
        }
        return true
    }

    static func choice(requested: String, available: [String], required: Bool) throws -> String? {
        if let match = available.first(where: {
            $0.caseInsensitiveCompare(requested.trimmingCharacters(in: .whitespacesAndNewlines)) == .orderedSame
        }) { return match }
        guard !required else {
            throw LogicianError.invalidArguments(
                "Requested plug-in format '\(requested)' is not exposed in the insert menu."
                    + " Available: \(available.joined(separator: ", ")). Nothing was selected."
            )
        }
        return available.first
    }
}
