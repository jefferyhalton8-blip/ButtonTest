import SwiftUI

struct ContentView: View {
    @State private var isSuccess = false

    private let purple = Color(red: 0.545, green: 0.361, blue: 0.965)

    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()

            Button {
                withAnimation(.easeInOut(duration: 0.2)) {
                    isSuccess = true
                }
            } label: {
                Text(isSuccess ? "SUCCESS" : "IT WORKS")
                    .font(.system(size: 17, weight: .semibold, design: .rounded))
                    .tracking(1.5)
                    .foregroundStyle(.white)
                    .frame(width: 240, height: 56)
                    .background(purple, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                    .contentShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            }
            .buttonStyle(PressableButtonStyle())
            .accessibilityLabel(isSuccess ? "Success" : "It works")
            .accessibilityHint("Turns the label into SUCCESS")
        }
    }
}

/// Subtle press feedback while keeping the label crisp.
private struct PressableButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.96 : 1)
            .opacity(configuration.isPressed ? 0.85 : 1)
            .animation(.easeOut(duration: 0.12), value: configuration.isPressed)
    }
}

#Preview {
    ContentView()
        .preferredColorScheme(.dark)
}
