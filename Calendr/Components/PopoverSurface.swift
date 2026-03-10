//
//  PopoverSurface.swift
//  Calendr
//
//  Created by Paker on 10/03/2026.
//

import AppKit

/// Centralised configuration for translucent popover surfaces.
///
/// Encapsulates the NSVisualEffectView setup (material, corner radius, optional border)
/// so that all popovers share a consistent look-and-feel without duplicating code.
/// When a native "Liquid Glass" surface becomes available in a future macOS release,
/// this is the single place to update the implementation.
struct PopoverSurface {

    /// Corner radius applied to the surface mask image.
    var cornerRadius: CGFloat = 12

    /// NSVisualEffectView material used as the initial background.
    /// Callers may update `view.material` after creation (e.g. via reactive bindings).
    var material: NSVisualEffectView.Material = .popover

    /// When `true`, renders a subtle 0.5 pt border using the system separator colour.
    var hasBorder: Bool = false

    /// Creates and returns a configured `NSVisualEffectView` ready to host content.
    func makeView() -> NSVisualEffectView {
        let view = NSVisualEffectView()
        view.state = .active
        view.material = material
        view.maskImage = .mask(withCornerRadius: cornerRadius)

        if hasBorder {
            view.wantsLayer = true
            view.layer?.borderWidth = 0.5
            view.layer?.borderColor = NSColor.separatorColor.cgColor
        }

        return view
    }
}
