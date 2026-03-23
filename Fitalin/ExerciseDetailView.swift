import SwiftUI

struct ExerciseDetailView: View {
    let exercise: Exercise
    @Binding var selectedExerciseIDs: Set<String>
    @Binding var hideTabBar: Bool
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var viewModel: TrainingViewModel

    private let neon = Color(red: 0.82, green: 0.96, blue: 0.20)

    private var isSelected: Bool {
        selectedExerciseIDs.contains(exercise.id)
    }

    var body: some View {
        ZStack(alignment: .top) {
            Color.black.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {

                    GifImageView(
                        url: exercise.videoURL,
                        fallbackURL: exercise.imageURL
                    )
                    .frame(maxWidth: .infinity)
                    .background(Color(red: 0.08, green: 0.08, blue: 0.09))

                    VStack(alignment: .leading, spacing: 20) {

                        // Ad + taglar
                        VStack(alignment: .leading, spacing: 10) {
                            Text(exercise.name)
                                .font(.system(size: 26, weight: .heavy))
                                .foregroundColor(.white)

                            HStack(spacing: 8) {
                                DetailTagBadge(text: exercise.displayCategory, color: neon)
                                if let eq = exercise.equipment {
                                    DetailTagBadge(text: eq.capitalized, color: .white.opacity(0.6))
                                }
                                if let target = exercise.target {
                                    DetailTagBadge(text: target.capitalized, color: neon.opacity(0.7))
                                }
                            }
                        }

                        // Əlavə Et düyməsi — adın altında
                        Button {
                            if isSelected {
                                selectedExerciseIDs.remove(exercise.id)
                            } else {
                                selectedExerciseIDs.insert(exercise.id)
                            }
                        } label: {
                            HStack(spacing: 10) {
                                Image(systemName: isSelected ? "checkmark.circle.fill" : "plus.circle.fill")
                                    .font(.system(size: 18, weight: .bold))
                                Text(isSelected ? "Seçimdən çıxar" : "Workuta Əlavə Et")
                                    .font(.system(size: 17, weight: .bold))
                            }
                            .foregroundColor(.black)
                            .frame(maxWidth: .infinity)
                            .frame(height: 52)
                            .background(isSelected ? Color.orange : neon)
                            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                            .animation(.easeInOut(duration: 0.2), value: isSelected)
                        }
                        .buttonStyle(.plain)

                        if let secondary = exercise.secondaryMuscles, !secondary.isEmpty {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("İkincil Əzələlər")
                                    .font(.system(size: 13, weight: .semibold))
                                    .foregroundColor(.white.opacity(0.45))

                                FlowLayout(spacing: 6) {
                                    ForEach(secondary, id: \.self) { muscle in
                                        Text(muscle.capitalized)
                                            .font(.system(size: 12, weight: .medium))
                                            .foregroundColor(.white.opacity(0.7))
                                            .padding(.horizontal, 10)
                                            .padding(.vertical, 5)
                                            .background(Color.white.opacity(0.06))
                                            .clipShape(Capsule())
                                    }
                                }
                            }
                        }

                        Divider().background(Color.white.opacity(0.08))

                        VStack(alignment: .leading, spacing: 10) {
                            Text("Təlimat")
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundColor(.white.opacity(0.45))

                            Text(exercise.instructionText)
                                .font(.system(size: 15))
                                .foregroundColor(.white.opacity(0.82))
                                .lineSpacing(6)
                        }

                        Spacer(minLength: 60)
                    }
                    .padding(20)
                }
            }

            // Geri düyməsi — həmişə yuxarıda
            VStack {
                HStack {
                    Button { dismiss() } label: {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 17, weight: .bold))
                            .foregroundColor(.white)
                            .frame(width: 44, height: 44)
                            .background(.ultraThinMaterial)
                            .clipShape(Circle())
                    }
                    .padding(16)
                    .padding(.top, 8)
                    Spacer()
                }
                Spacer()
            }
        }
        .toolbar(.hidden, for: .navigationBar)
        .onAppear { hideTabBar = true }
        .onDisappear { hideTabBar = false }
    }
}

struct DetailTagBadge: View {
    let text: String
    let color: Color

    var body: some View {
        Text(text)
            .font(.system(size: 12, weight: .semibold))
            .foregroundColor(color)
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(color.opacity(0.12))
            .clipShape(Capsule())
    }
}

struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let width = proposal.width ?? 0
        var height: CGFloat = 0
        var x: CGFloat = 0
        var y: CGFloat = 0
        var rowHeight: CGFloat = 0

        for view in subviews {
            let size = view.sizeThatFits(.unspecified)
            if x + size.width > width, x > 0 {
                y += rowHeight + spacing
                x = 0
                rowHeight = 0
            }
            rowHeight = max(rowHeight, size.height)
            x += size.width + spacing
        }
        height = y + rowHeight
        return CGSize(width: width, height: height)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var x = bounds.minX
        var y = bounds.minY
        var rowHeight: CGFloat = 0

        for view in subviews {
            let size = view.sizeThatFits(.unspecified)
            if x + size.width > bounds.maxX, x > bounds.minX {
                y += rowHeight + spacing
                x = bounds.minX
                rowHeight = 0
            }
            view.place(at: CGPoint(x: x, y: y), proposal: ProposedViewSize(size))
            rowHeight = max(rowHeight, size.height)
            x += size.width + spacing
        }
    }
}
