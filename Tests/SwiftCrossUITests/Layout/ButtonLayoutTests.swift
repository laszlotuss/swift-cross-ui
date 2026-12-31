import Testing

import DummyBackend
@testable @_spi(Backends) import SwiftCrossUI

@Suite("Testing for button layouts")
struct ButtonLayoutTests {
    @MainActor
    @Test("Buttons with labels of unlimited width share the space of a stack")
    func unlimitedWidthLabels() {
        let view = HStack(spacing: 0) {
            Button(action: {}) {
                Text("A").frame(maxWidth: .infinity)
            }
            Button(action: {}) {
                Text("B").frame(maxWidth: .infinity)
            }
        }

        let result = ViewGraphHelpers.computeLayout(
            of: view,
            proposedSize: ProposedViewSize(200, 100)
        )

        #expect(result.size.width == 200)
    }
}
