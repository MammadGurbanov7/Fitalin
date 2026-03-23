import SwiftUI

struct ActiveWorkoutView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var viewModel: TrainingViewModel

    @State var workoutExercises: [WorkoutExercise]
    @State private var showRestTimer = false
    @State private var currentRestSeconds = 60
    @State private var showSavedAlert = false

    private let neon = Color(red: 0.82, green: 0.96, blue: 0.20)

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Active Workout")
                        .font(.system(size: 28, weight: .heavy))
                        .foregroundColor(.white)
                        .padding(.top, 8)

                    ForEach($workoutExercises) { $workoutExercise in
                        VStack(alignment: .leading, spacing: 14) {
                            HStack {
                                Text(workoutExercise.exercise.name)
                                    .font(.system(size: 20, weight: .bold))
                                    .foregroundColor(.white)

                                Spacer()

                                Image(systemName: workoutExercise.exercise.systemImage)
                                    .foregroundColor(neon)
                            }

                            ForEach($workoutExercise.sets) { $set in
                                WorkoutSetRow(
                                    set: $set,
                                    onComplete: {
                                        currentRestSeconds = set.restSeconds
                                        showRestTimer = true
                                    }
                                )
                            }

                            Button {
                                workoutExercise.sets.append(WorkoutSet())
                            } label: {
                                HStack(spacing: 8) {
                                    Image(systemName: "plus")
                                    Text("Add Set")
                                }
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.black)
                                .padding(.horizontal, 14)
                                .padding(.vertical, 10)
                                .background(neon)
                                .clipShape(Capsule())
                            }
                            .buttonStyle(.plain)
                        }
                        .padding(16)
                        .background(
                            RoundedRectangle(cornerRadius: 22, style: .continuous)
                                .fill(Color.white.opacity(0.06))
                        )
                    }

                    Button {
                        finishWorkout()
                    } label: {
                        Text("Finish Workout")
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(.black)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(neon)
                            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                    }
                    .buttonStyle(.plain)
                    .padding(.top, 8)

                    Spacer(minLength: 120)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 30)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showRestTimer) {
            RestTimerView(seconds: currentRestSeconds)
        }
        .alert("Workout saved", isPresented: $showSavedAlert) {
            Button("OK") {
                dismiss()
            }
        } message: {
            Text("Məşq history-yə əlavə olundu.")
        }
    }

    private func finishWorkout() {
        viewModel.saveWorkout(workoutExercises)
        viewModel.resetWorkout()
        showSavedAlert = true
    }
}

struct WorkoutSetRow: View {
    @Binding var set: WorkoutSet
    let onComplete: () -> Void

    private let neon = Color(red: 0.82, green: 0.96, blue: 0.20)

    var body: some View {
        HStack(alignment: .bottom, spacing: 10) {
            Button {
                let wasCompleted = set.isCompleted
                set.isCompleted.toggle()

                if !wasCompleted && set.isCompleted {
                    onComplete()
                }
            } label: {
                Image(systemName: set.isCompleted ? "checkmark.circle.fill" : "circle")
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundColor(set.isCompleted ? neon : .white.opacity(0.35))
                    .frame(width: 28, height: 42)
            }
            .buttonStyle(.plain)

            CustomWorkoutField(title: "KG", text: $set.weight)
            CustomWorkoutField(title: "REPS", text: $set.reps)

            Menu {
                Button("60 sec") { set.restSeconds = 60 }
                Button("90 sec") { set.restSeconds = 90 }
                Button("120 sec") { set.restSeconds = 120 }
            } label: {
                Text("\(set.restSeconds)s")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.black)
                    .frame(height: 42)
                    .padding(.horizontal, 12)
                    .background(neon)
                    .clipShape(Capsule())
            }
            .buttonStyle(.plain)

            Spacer()
        }
    }
}

struct CustomWorkoutField: View {
    let title: String
    @Binding var text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(size: 11, weight: .medium))
                .foregroundColor(.white.opacity(0.5))

            TextField("0", text: $text)
                .keyboardType(.numberPad)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.white)
                .padding(.horizontal, 12)
                .frame(height: 42)
                .background(
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(Color.white.opacity(0.06))
                )
        }
        .frame(width: 90)
    }
}
