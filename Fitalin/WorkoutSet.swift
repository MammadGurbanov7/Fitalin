import Foundation

struct WorkoutSet: Identifiable, Hashable, Codable {
    let id: UUID
    var weight: String
    var reps: String
    var isCompleted: Bool
    var restSeconds: Int

    init(
        id: UUID = UUID(),
        weight: String = "",
        reps: String = "",
        isCompleted: Bool = false,
        restSeconds: Int = 60
    ) {
        self.id = id
        self.weight = weight
        self.reps = reps
        self.isCompleted = isCompleted
        self.restSeconds = restSeconds
    }
}
