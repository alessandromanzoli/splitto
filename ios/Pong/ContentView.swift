import SwiftUI
import WebKit

/// Mostra il gioco (pong/index.html, incluso nel bundle) a tutto schermo.
struct ContentView: View {
    var body: some View {
        GameWebView()
            .ignoresSafeArea()
            .background(Color(red: 7 / 255, green: 10 / 255, blue: 20 / 255))
    }
}

struct GameWebView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true
        config.mediaTypesRequiringUserActionForPlayback = []

        let webView = WKWebView(frame: .zero, configuration: config)
        webView.isOpaque = false
        webView.backgroundColor = UIColor(red: 7 / 255, green: 10 / 255, blue: 20 / 255, alpha: 1)
        webView.scrollView.isScrollEnabled = false
        webView.scrollView.bounces = false
        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.allowsBackForwardNavigationGestures = false
        webView.allowsLinkPreview = false

        // La cartella "pong" del repository va aggiunta al progetto come
        // riferimento a cartella (icona blu): così il file resta uno solo.
        if let url = Bundle.main.url(forResource: "index", withExtension: "html", subdirectory: "pong") {
            webView.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        }
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
