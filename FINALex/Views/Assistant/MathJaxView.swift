//
//  MathJaxView.swift
//  FINALex
//
//  Created by Claude on 3/10/26.
//

import SwiftUI
import WebKit

struct MathJaxView: NSViewRepresentable {
    let latex: String
    let isDisplay: Bool    // true = 块级公式，false = 行内公式

    func makeNSView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        let webView = WKWebView(frame: .zero, configuration: config)
        webView.setValue(false, forKey: "drawsBackground")
        loadMath(in: webView)
        return webView
    }

    func updateNSView(_ webView: WKWebView, context: Context) {
        loadMath(in: webView)
    }

    private func loadMath(in webView: WKWebView) {
        let displayStyle = isDisplay ? "block" : "inline"
        let delimiter = isDisplay ? "$$" : "$"

        let html = """
        <!DOCTYPE html>
        <html>
        <head>
        <meta charset="utf-8">
        <script src="https://cdn.jsdelivr.net/npm/mathjax@3/es5/tex-svg.js"></script>
        <style>
          body {
            margin: 0; padding: 0;
            background: transparent;
            font-size: 14px;
            color: \(NSColor.labelColor.hexString);
            display: \(displayStyle);
          }
          svg { max-width: 100%; }
        </style>
        </head>
        <body>
        \(delimiter)\(latex)\(delimiter)
        </body>
        </html>
        """
        webView.loadHTMLString(html, baseURL: nil)
    }
}

extension NSColor {
    var hexString: String {
        guard let rgb = usingColorSpace(.deviceRGB) else { return "#ffffff" }
        return String(format: "#%02X%02X%02X",
                      Int(rgb.redComponent * 255),
                      Int(rgb.greenComponent * 255),
                      Int(rgb.blueComponent * 255))
    }
}
