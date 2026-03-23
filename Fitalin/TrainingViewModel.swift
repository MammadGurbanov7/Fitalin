import Foundation
import SwiftUI

@MainActor
final class TrainingViewModel: ObservableObject {
    @Published var selectedExercises: [Exercise] = []
    @Published var activeWorkout: [WorkoutExercise] = []
    @Published var history: [WorkoutSession] = []

    private let historyKey = "fitalin_workout_history"

    init() {
        loadHistory()
    }

    func startWorkout(from exercises: [Exercise]) {
        selectedExercises = exercises
        activeWorkout = exercises.map { WorkoutExercise(exercise: $0) }
    }

    func resetWorkout() {
        selectedExercises = []
        activeWorkout = []
    }

    func saveWorkout(_ workoutExercises: [WorkoutExercise]) {
        let sessionExercises = workoutExercises.map { exercise in
            WorkoutExerciseRecord(
                name: exercise.exercise.name,
                category: exercise.exercise.category,
                sets: exercise.sets.map {
                    WorkoutSetRecord(
                        weight: $0.weight,
                        reps: $0.reps,
                        restSeconds: $0.restSeconds,
                        isCompleted: $0.isCompleted
                    )
                }
            )
        }

        let session = WorkoutSession(exercises: sessionExercises)
        history.insert(session, at: 0)
        persistHistory()
    }

    private func persistHistory() {
        do {
            let data = try JSONEncoder().encode(history)
            UserDefaults.standard.set(data, forKey: historyKey)
        } catch {
            print("Save history error: \(error)")
        }
    }

    private func loadHistory() {
        guard let data = UserDefaults.standard.data(forKey: historyKey) else { return }

        do {
            history = try JSONDecoder().decode([WorkoutSession].self, from: data)
        } catch {
            print("Load history error: \(error)")
        }
    }
}
