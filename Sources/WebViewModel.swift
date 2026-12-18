import Combine
import Foundation
import Network
import UIKit
import WebKit

@MainActor
final class WebViewModel: ObservableObject {
    @Published var hasFinishedInitialLoad = false
    @Published var isLoading = true
    @Published var estimatedProgress: Double = 0.0
    @Published var errorMessage: String?
    @Published var isDarkTheme = true
    @Published var isOffline = false

    weak var webView: WKWebView?

    private let pathMonitor = NWPathMonitor()
    private let monitorQueue = DispatchQueue(label: "com.iphonebaclieu.sinhstore.network")

    init() {
        pathMonitor.pathUpdateHandler = { [weak self] path in
            let offline = (path.status != .satisfied)
            Task { @MainActor [weak self] in
                guard let self = self else { return }
                let wasOfflineOrErrored = self.isOffline || (self.errorMessage != nil)
                self.isOffline = offline
                if !offline && wasOfflineOrErrored {
                    self.reload()
                }
            }
        }
        pathMonitor.start(queue: monitorQueue)
    }

    deinit {
        pathMonitor.cancel()
    }

    func loadHome() {
        errorMessage = nil
        var request = URLRequest(url: AppConfig.homeURL)
        request.cachePolicy = .useProtocolCachePolicy
        request.timeoutInterval = 25
        webView?.load(request)
    }

    func reload() {
        errorMessage = nil
        guard let webView = webView else { return }
        if let current = webView.url, AppConfig.isAllowedInternalURL(current) {
            webView.reload()
        } else {
            loadHome()
        }
    }

    func updateTheme(isDark: Bool) {
        guard isDarkTheme != isDark else { return }
        isDarkTheme = isDark
        let bg = isDark ? AppConfig.darkUIColor : AppConfig.lightUIColor
        webView?.backgroundColor = bg
        webView?.scrollView.backgroundColor = bg
    }

    func presentAirPrint() {
        guard let webView = webView else { return }
        let printController = UIPrintInteractionController.shared
        let printInfo = UIPrintInfo(dictionary: nil)
        printInfo.outputType = .general
        printInfo.jobName = AppConfig.appName
        printController.printInfo = printInfo
        printController.printFormatter = webView.viewPrintFormatter()
        printController.present(animated: true, completionHandler: nil)
    }
}
