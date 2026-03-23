import Foundation

struct WorkoutSession: Identifiable, Codable, Hashable {
    let id: UUID
    let date: Date
    let exercises: [WorkoutExerciseRecord]

    init(
        id: UUID = UUID(),
        date: Date = Date(),
        exercises: [WorkoutExerciseRecord]
    ) {
        self.id = id
        self.date = date
        self.exercises = exercises
    }
}

struct WorkoutExerciseRecord: Identifiable, Codable, Hashable {
    let id: UUID
    let name: String
    let category: String
    let sets: [WorkoutSetRecord]

    init(
        id: UUID = UUID(),
        name: String,
        category: String,
        sets: [WorkoutSetRecord]
    ) {
        self.id = id
        self.name = name
        self.category = category
        self.sets = sets
    }
}

struct WorkoutSetRecord: Identifiable, Codable, Hashable {
    let id: UUID
    let weight: String
    let reps: String
    let restSeconds: Int
    let isCompleted: Bool

    init(
        id: UUID = UUID(),
        weight: String,
        reps: String,
        restSeconds: Int,
        isCompleted: Bool
    ) {
        self.id = id
        self.weight = weight
        self.reps = reps
        self.restSeconds = restSeconds
        self.isCompleted = isCompleted
    }
}
