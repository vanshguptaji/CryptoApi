//
//  CircleButtonAnimationView.swift
//  CryptoAPI
//
//  Created by vansh gupta on 04/11/26.
//

import SwiftUI

// MARK: - CIRCLE BUTTON ANIMATION VIEW (CircleButtonAnimationView.swift)
struct CircleButtonAnimationView: View {
    
    @Binding var animate: Bool
    
    var body: some View {
        Circle()
            .stroke(lineWidth: 5.0)
            .scaleEffect(animate ? 1.0 : 0.0)
            .opacity(animate ? 0.0 : 1.0)
            .animation(animate ? Animation.easeOut(duration: 1.0) : .none, value: animate)
    }
}

// MARK: - PREVIEW
#Preview(traits: .sizeThatFitsLayout) {
    CircleButtonAnimationView(animate: .constant(false))
        .foregroundColor(.red)
        .frame(width: 100, height: 100)
}

/*
 ================================================================================
                                 NOTES & CONCEPTS
 ================================================================================

 1. PULSE / RIPPLE ANIMATION PATTERN:
    ----------------------------------------------------------------------------
    - `.stroke(lineWidth: 5.0)` creates an outlined circle ring.
    - `.scaleEffect(animate ? 1.0 : 0.0)` expands the circle outward from zero to
      full size as `animate` flips to `true`.
    - `.opacity(animate ? 0.0 : 1.0)` fades out the ring as it reaches maximum scale,
      producing a smooth ripple burst effect.

 2. SWIFTUI ANIMATION API UPDATES:
    ----------------------------------------------------------------------------
    - `.scaleEffect` replaces `.scale` for standard SwiftUI scale transformations.
    - `.animation(..., value: animate)` explicitly binds the transition to changes in
      the `animate` state variable, replacing the deprecated legacy `.animation(...)` syntax.
 ================================================================================
 */
