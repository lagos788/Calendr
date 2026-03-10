//
//  GlassCardModifier.swift
//  Calendr
//
//  Created by Paker on 10/03/2026.
//

import SwiftUI

/// A reusable SwiftUI `ViewModifier` that applies a glass card visual style.
///
/// On **macOS 26 and later**, this uses the native `glassEffect()` to render
/// the Liquid Glass appearance. On earlier versions, it falls back to a
/// `.regularMaterial` background clipped to a rounded rectangle.
///
/// Usage:
/// ```swift
/// someView.glassCard()
/// someView.glassCard(cornerRadius: 6)
/// ```
struct GlassCardModifier: ViewModifier {

    var cornerRadius: CGFloat

    init(cornerRadius: CGFloat = 10) {
        self.cornerRadius = cornerRadius
    }

    @ViewBuilder
    func body(content: Content) -> some View {
        if #available(macOS 26.0, *) {
            content.glassEffect()
        } else {
            content
                .background(.regularMaterial, in: .rect(cornerRadius: cornerRadius))
        }
    }
}

extension View {

    /// Applies a glass card visual effect.
    ///
    /// Uses native `glassEffect()` on macOS 26+; falls back to a material background
    /// with rounded corners on earlier macOS versions.
    func glassCard(cornerRadius: CGFloat = 10) -> some View {
        modifier(GlassCardModifier(cornerRadius: cornerRadius))
    }
}
