import Foundation

struct WorkoutExercise: Identifiable, Hashable, Codable {
    let id: UUID
    let exercise: Exercise
    var sets: [WorkoutSet]

    init(
        id: UUID = UUID(),
        exercise: Exercise,
        sets: [WorkoutSet] = [WorkoutSet(), WorkoutSet(), WorkoutSet()]
    ) {
        self.id = id
        self.exercise = exercise
        self.sets = sets
    }
}
