import SwiftUI
import SDWebImageSwiftUI

struct GifImageView: View {
    let url: URL?
    let fallbackURL: URL?

    private let neon = Color(red: 0.82, green: 0.96, blue: 0.20)

    var body: some View {
        Group {
            if let url {
                AnimatedImage(url: url, isAnimating: .constant(true))
                    .resizable()
                    .scaledToFit()
                    .background(Color.white.opacity(0.06))
            } else {
                WebImage(url: fallbackURL) { image in
                    image.resizable().scaledToFit()
                } placeholder: {
                    placeholderView
                }
            }
        }
    }

    private var placeholderView: some View {
        Rectangle()
            .fill(Color.white.opacity(0.06))
            .frame(height: 280)
            .overlay(
                ProgressView()
                    .tint(neon)
                    .scaleEffect(1.4)
            )
    }
}
