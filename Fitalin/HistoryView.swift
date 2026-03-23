import SwiftUI

struct HistoryView: View {
    @EnvironmentObject var viewModel: TrainingViewModel

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                if viewModel.history.isEmpty {
                    VStack(spacing: 12) {
                        Text("History")
                            .font(.system(size: 28, weight: .heavy))
                            .foregroundColor(.white)

                        Text("Hələ save olunmuş workout yoxdur")
                            .foregroundColor(.white.opacity(0.55))
                    }
                } else {
                    ScrollView(showsIndicators: false) {
                        VStack(alignment: .leading, spacing: 16) {
                            Text("History")
                                .font(.system(size: 28, weight: .heavy))
                                .foregroundColor(.white)
                                .padding(.top, 8)

                            ForEach(viewModel.history) { session in
                                VStack(alignment: .leading, spacing: 12) {
                                    Text(session.date.formatted(date: .abbreviated, time: .shortened))
                                        .font(.system(size: 14, weight: .medium))
                                        .foregroundColor(.white.opacity(0.55))

                                    ForEach(session.exercises) { exercise in
                                        VStack(alignment: .leading, spacing: 6) {
                                            Text(exercise.name)
                                                .font(.system(size: 18, weight: .bold))
                                                .foregroundColor(.white)

                                            Text(exercise.category)
                                                .font(.system(size: 13, weight: .medium))
                                                .foregroundColor(.white.opacity(0.5))

                                            ForEach(Array(exercise.sets.enumerated()), id: \.element.id) { index, set in
                                                Text("Set \(index + 1): \(set.weight) kg × \(set.reps) reps")
                                                    .font(.system(size: 14, weight: .medium))
                                                    .foregroundColor(.white.opacity(0.82))
                                            }
                                        }
                                        .padding(12)
                                        .background(
                                            RoundedRectangle(cornerRadius: 16, style: .continuous)
                                                .fill(Color.white.opacity(0.05))
                                        )
                                    }
                                }
                                .padding(16)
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
            }
            .toolbar(.hidden, for: .navigationBar)
        }
    }
}
