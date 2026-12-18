import SwiftUI
import UIKit

enum AppConfig {
    static let appName = "Sinh Store"
    static let subtitle = "HỆ THỐNG TRA CỨU NỘI BỘ"
    static let homeURL = URL(string: "https://iphonebaclieu.com/noi_bo/tra_cuu.php")!

    static let allowedBaseDomain = "iphonebaclieu.com"

    static let darkBackground = Color(red: 5.0 / 255.0, green: 6.0 / 255.0, blue: 10.0 / 255.0)
    static let lightBackground = Color(red: 244.0 / 255.0, green: 246.0 / 255.0, blue: 251.0 / 255.0)
    static let accentRed = Color(red: 239.0 / 255.0, green: 68.0 / 255.0, blue: 68.0 / 255.0)
    static let accentOrange = Color(red: 249.0 / 255.0, green: 115.0 / 255.0, blue: 22.0 / 255.0)

    static let darkUIColor = UIColor(red: 5.0 / 255.0, green: 6.0 / 255.0, blue: 10.0 / 255.0, alpha: 1.0)
    static let lightUIColor = UIColor(red: 244.0 / 255.0, green: 246.0 / 255.0, blue: 251.0 / 255.0, alpha: 1.0)
    static let accentRedUIColor = UIColor(red: 239.0 / 255.0, green: 68.0 / 255.0, blue: 68.0 / 255.0, alpha: 1.0)

    static func isAllowedInternalURL(_ url: URL) -> Bool {
        let scheme = (url.scheme ?? "").lowercased()
        if ["about", "blob", "data"].contains(scheme) {
            return true
        }
        guard scheme == "http" || scheme == "https" else {
            return false
        }
        guard let host = url.host?.lowercased() else {
            return false
        }
        return host == allowedBaseDomain || host.hasSuffix(".\(allowedBaseDomain)")
    }
}
