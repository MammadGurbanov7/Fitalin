import SwiftUI

struct ExerciseListView: View {
    let category: String
    @Binding var hideTabBar: Bool

    @EnvironmentObject var viewModel: TrainingViewModel
    @ObservedObject private var repo = ExerciseRepository.shared

    @State private var selectedExerciseIDs: Set<String> = []
    @State private var goToWorkout = false
    @State private var searchText = ""

    private let neon = Color(red: 0.82, green: 0.96, blue: 0.20)
    private let cardColor = Color(red: 0.05, green: 0.05, blue: 0.06)
    private let selectedFill = Color(red: 0.20, green: 0.28, blue: 0.00).opacity(0.35)

    private var allExercises: [Exercise] {
        repo.exercises(for: category)
    }

    private var exercises: [Exercise] {
        guard !searchText.isEmpty else { return allExercises }
        return allExercises.filter {
            $0.name.localizedCaseInsensitiveContains(searchText) ||
            ($0.equipment ?? "").localizedCaseInsensitiveContains(searchText)
        }
    }

    private var selectedExercises: [Exercise] {
        allExercises.filter { selectedExerciseIDs.contains($0.id) }
    }

    private var workoutItems: [WorkoutExercise] {
        selectedExercises.map { WorkoutExercise(exercise: $0) }
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 0) {
                header.padding(.bottom, 12)

                HStack(spacing: 10) {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.white.opacity(0.4))
                    TextField("Axtar...", text: $searchText)
                        .foregroundColor(.white)
                        .tint(neon)
                }
                .padding(12)
                .background(Color.white.opacity(0.06))
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                .padding(.horizontal, 20)
                .padding(.bottom, 12)

                if allExercises.isEmpty {
                    Spacer()
                    ProgressView().tint(neon).scaleEffect(1.4)
                    Spacer()
                } else {
                    ScrollView(showsIndicators: false) {
                        LazyVStack(spacing: 14) {
                            ForEach(exercises, id: \.id) { exercise in
                                ZStack {
                                    NavigationLink {
                                        ExerciseDetailView(
                                            exercise: exercise,
                                            selectedExerciseIDs: $selectedExerciseIDs,
                                            hideTabBar: $hideTabBar
                                        )
                                        .environmentObject(viewModel)
                                    } label: {
                                        exerciseCard(for: exercise)
                                    }
                                    .buttonStyle(.plain)

                                    HStack {
                                        Spacer()
                                        checkboxButton(for: exercise)
                                            .padding(.trailing, 16)
                                    }
                                }
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, selectedExerciseIDs.isEmpty ? 20 : 90)
                    }
                }
            }
        }
        .safeAreaInset(edge: .bottom) {
            if !selectedExerciseIDs.isEmpty {
                Button { goToWorkout = true } label: {
                    Text("Start Workout (\(selectedExerciseIDs.count))")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(neon)
                        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                }
                .buttonStyle(.plain)
                .padding(.horizontal, 20)
                .padding(.bottom, 100)
                .padding(.top, 8)
                .background(
                    Color.black.ignoresSafeArea()
                )
                .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }        .background(
            NavigationLink(
                destination: ActiveWorkoutView(workoutExercises: workoutItems)
                    .environmentObject(viewModel),
                isActive: $goToWorkout
            ) {
                EmptyView()
            }
            .hidden()
        )
        .toolbar(.hidden, for: .navigationBar)
        .animation(.easeInOut(duration: 0.2), value: selectedExerciseIDs)
        .onAppear { hideTabBar = false }
        .onDisappear { hideTabBar = false }
    }

    private var header: some View {
        HStack(spacing: 16) {
            BackCircleButton()
            VStack(alignment: .leading, spacing: 4) {
                Text(category)
                    .font(.system(size: 28, weight: .heavy))
                    .foregroundColor(.white)
                Text("\(allExercises.count) məşq")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.white.opacity(0.45))
            }
            Spacer()
        }
        .padding(.horizontal, 20)
        .padding(.top, 8)
    }

    @ViewBuilder
    private func exerciseCard(for exercise: Exercise) -> some View {
        let isSelected = selectedExerciseIDs.contains(exercise.id)

        HStack(spacing: 16) {
            AsyncImage(url: exercise.imageURL) { phase in
                switch phase {
                case .success(let img):
                    img.resizable().scaledToFill()
                default:
                    Color.white.opacity(0.06)
                }
            }
            .frame(width: 72, height: 72)
            .background(Color.white.opacity(0.06))
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
            .clipped()

            VStack(alignment: .leading, spacing: 6) {
                Text(exercise.name)
                    .font(.system(size: 17, weight: .bold))
                    .foregroundColor(.white)
                    .lineLimit(2)

                if let equipment = exercise.equipment {
                    Text(equipment.capitalized)
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(.white.opacity(0.48))
                }
            }

            Spacer(minLength: 48)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(isSelected ? selectedFill : cardColor)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(isSelected ? neon.opacity(0.65) : Color.clear, lineWidth: 1.5)
        )
    }

    @ViewBuilder
    private func checkboxButton(for exercise: Exercise) -> some View {
        let isSelected = selectedExerciseIDs.contains(exercise.id)

        Button {
            if isSelected {
                selectedExerciseIDs.remove(exercise.id)
            } else {
                selectedExerciseIDs.insert(exercise.id)
            }
        } label: {
            ZStack {
                Circle()
                    .stroke(Color.white.opacity(0.25), lineWidth: 2.5)
                    .frame(width: 34, height: 34)

                if isSelected {
                    Circle()
                        .fill(neon)
                        .frame(width: 34, height: 34)
                    Image(systemName: "checkmark")
                        .font(.system(size: 15, weight: .bold))
                        .foregroundColor(.black)
                }
            }
        }
        .buttonStyle(.plain)
    }
}

struct BackCircleButton: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        Button { dismiss() } label: {
            Image(systemName: "chevron.left")
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(.white)
                .frame(width: 52, height: 52)
                .background(Color.white.opacity(0.08))
                .clipShape(Circle())
        }
        .buttonStyle(.plain)
    }
}
