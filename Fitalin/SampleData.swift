import Foundation

// SampleData is kept for legacy compatibility
enum SampleData {
    static var exercises: [Exercise] {
        ExerciseRepository.shared.exercises
    }
}
