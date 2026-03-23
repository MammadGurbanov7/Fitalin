import SwiftUI

struct RestTimerView: View {
    @Environment(\.dismiss) private var dismiss

    let seconds: Int
    @State private var remaining: Int
    @State private var progress: CGFloat = 1.0
    @State private var timer: Timer?

    init(seconds: Int) {
        self.seconds = seconds
        _remaining = State(initialValue: seconds)
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 28) {
                Spacer().frame(height: 30)

                VStack(spacing: 10) {
                    Text("Take a Rest")
                        .font(.system(size: 34, weight: .heavy))
                        .foregroundColor(.white)

                    Text("Next set üçün hazırlaş")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.white.opacity(0.6))
                }

                ZStack {
                    Circle()
                        .stroke(Color.white.opacity(0.12), lineWidth: 16)
                        .frame(width: 220, height: 220)

                    Circle()
                        .trim(from: 0, to: progress)
                        .stroke(
                            Color.cyan,
                            style: StrokeStyle(lineWidth: 16, lineCap: .round)
                        )
                        .rotationEffect(.degrees(-90))
                        .frame(width: 220, height: 220)

                    VStack(spacing: 6) {
                        Text(timeString)
                            .font(.system(size: 48, weight: .bold))
                            .foregroundColor(.white)

                        Text("secs")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundColor(.white.opacity(0.6))
                    }
                }

                Button {
                    dismissTimer()
                } label: {
                    Text("Skip")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(.white)
                        .frame(width: 220, height: 54)
                        .overlay(
                            RoundedRectangle(cornerRadius: 27)
                                .stroke(Color.cyan, lineWidth: 2)
                        )
                }

                Button {
                    dismissTimer()
                } label: {
                    Text("NEXT")
                        .font(.system(size: 22, weight: .heavy))
                        .foregroundColor(.cyan)
                }

                Spacer()
            }
            .padding()
        }
        .presentationDetents([.large])
        .presentationDragIndicator(.hidden)
        .onAppear {
            startTimer()
        }
        .onDisappear {
            timer?.invalidate()
        }
    }

    private var timeString: String {
        let minutes = remaining / 60
        let secs = remaining % 60
        return String(format: "%d:%02d", minutes, secs)
    }

    private func startTimer() {
        timer?.invalidate()
        progress = 1.0

        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { t in
            if remaining > 0 {
                remaining -= 1
                progress = CGFloat(remaining) / CGFloat(max(seconds, 1))
            } else {
                t.invalidate()
                dismiss()
            }
        }
    }

    private func dismissTimer() {
        timer?.invalidate()
        dismiss()
    }
}
