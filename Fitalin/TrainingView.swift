import SwiftUI

struct TrainingView: View {
    private let neon = Color(red: 0.82, green: 0.96, blue: 0.20)

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Training")
                            .font(.system(size: 28, weight: .heavy))
                            .foregroundColor(.white)
                            .padding(.top, 10)

                        ForEach(Array(ExerciseRepository.shared.exercises.prefix(20)), id: \.id) { exercise in
                            HStack(spacing: 14) {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                                        .fill(Color.white.opacity(0.06))
                                        .frame(width: 72, height: 72)

                                    Image(systemName: exercise.systemImage)
                                        .font(.system(size: 24, weight: .medium))
                                        .foregroundColor(neon)
                                }

                                VStack(alignment: .leading, spacing: 6) {
                                    Text(exercise.name)
                                        .font(.system(size: 20, weight: .bold))
                                        .foregroundColor(.white)

                                    Text(exercise.displayCategory)
                                        .font(.system(size: 14, weight: .medium))
                                        .foregroundColor(.white.opacity(0.55))
                                }

                                Spacer()
                            }
                            .padding(14)
                            .background(
                                RoundedRectangle(cornerRadius: 22, style: .continuous)
                                    .fill(Color.white.opacity(0.06))
                            )
                        }

                        Spacer(minLength: 120)
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 20)
                }
            }
            .toolbar(.hidden, for: .navigationBar)
        }
    }
}
