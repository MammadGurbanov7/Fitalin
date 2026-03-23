import SwiftUI

struct HomeView: View {
    @Binding var hideTabBar: Bool
    private let neon = Color(red: 0.82, green: 0.96, blue: 0.20)
    @ObservedObject private var repo = ExerciseRepository.shared

    private var categories: [(String, String)] {
        repo.categories.map { category in
            let sample = repo.exercises(for: category).first
            return (category, sample?.systemImage ?? "figure.strengthtraining.traditional")
        }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 28) {

                        VStack(alignment: .leading, spacing: 8) {
                            (
                                Text("HELLO ")
                                    .foregroundColor(.white)
                                +
                                Text("Mamed Gurbanov,")
                                    .foregroundColor(neon)
                            )
                            .font(.system(size: 25, weight: .heavy))

                            Text("Good morning")
                                .font(.title3)
                                .foregroundColor(.white.opacity(0.55))
                        }

                        Text("Kateqoriyalar")
                            .font(.title2.weight(.bold))
                            .foregroundColor(.white)

                        if repo.exercises.isEmpty {
                            HStack {
                                Spacer()
                                ProgressView()
                                    .tint(neon)
                                    .scaleEffect(1.4)
                                Spacer()
                            }
                            .padding(.top, 40)
                        } else {
                            LazyVGrid(
                                columns: [
                                    GridItem(.flexible(), spacing: 16),
                                    GridItem(.flexible(), spacing: 16),
                                    GridItem(.flexible(), spacing: 16)
                                ],
                                spacing: 16
                            ) {
                                ForEach(categories, id: \.0) { item in
                                    NavigationLink {
                                        ExerciseListView(category: item.0, hideTabBar: $hideTabBar)
                                    } label: {
                                        VStack(spacing: 12) {
                                            ZStack {
                                                RoundedRectangle(cornerRadius: 22, style: .continuous)
                                                    .fill(Color.white.opacity(0.06))
                                                    .frame(width: 82, height: 82)

                                                Image(systemName: item.1)
                                                    .font(.system(size: 28, weight: .medium))
                                                    .foregroundColor(neon)
                                            }

                                            Text(item.0)
                                                .font(.system(size: 13, weight: .medium))
                                                .foregroundColor(.white.opacity(0.9))
                                                .multilineTextAlignment(.center)
                                        }
                                        .frame(maxWidth: .infinity)
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                        }

                        Spacer(minLength: 120)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 24)
                }
            }
            .toolbar(.hidden, for: .navigationBar)
            .onAppear { hideTabBar = false }
        }
    }
}
