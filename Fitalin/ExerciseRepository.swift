import Foundation

final class ExerciseRepository: ObservableObject {
    static let shared = ExerciseRepository()

    @Published private(set) var exercises: [Exercise] = []

    private init() {
        loadExercises()
    }

    private func loadExercises() {
        DispatchQueue.global(qos: .background).async {
            guard let url = Bundle.main.url(forResource: "exercises", withExtension: "json") else {
                print("❌ exercises.json not found in bundle")
                return
            }
            do {
                let data = try Data(contentsOf: url)
                let loaded = try JSONDecoder().decode([Exercise].self, from: data)
                DispatchQueue.main.async {
                    self.exercises = loaded
                    print("✅ Loaded \(loaded.count) exercises")
                }
            } catch {
                print("❌ Decode error: \(error)")
            }
        }
    }

    var categories: [String] {
        Array(Set(exercises.map { $0.displayCategory })).sorted()
    }

    func exercises(for category: String) -> [Exercise] {
        exercises.filter { $0.displayCategory == category }
    }
}
