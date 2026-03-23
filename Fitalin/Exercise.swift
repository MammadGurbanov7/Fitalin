import Foundation

struct Exercise: Identifiable, Hashable, Codable {
    let id: String
    let name: String
    let category: String
    let bodyPart: String?
    let equipment: String?
    let target: String?
    let muscleGroup: String?
    let secondaryMuscles: [String]?
    let instructions: ExerciseInstructions?
    let image: String?
    let gifUrl: String?

    enum CodingKeys: String, CodingKey {
        case id, name, category, equipment, target
        case bodyPart         = "body_part"
        case muscleGroup      = "muscle_group"
        case secondaryMuscles = "secondary_muscles"
        case instructions
        case image
        case gifUrl           = "gif_url"
    }

    static let baseURL = "https://raw.githubusercontent.com/hasaneyldrm/exercises-dataset/main/"

    var imageURL: URL? {
        guard let image else { return nil }
        return URL(string: Self.baseURL + image)
    }

    var videoURL: URL? {
        guard let gifUrl else { return nil }
        return URL(string: Self.baseURL + gifUrl)
    }

    var displayCategory: String {
        let raw = bodyPart ?? category
        return raw
            .replacingOccurrences(of: "_", with: " ")
            .split(separator: " ")
            .map { $0.capitalized }
            .joined(separator: " ")
    }

    var systemImage: String {
        switch displayCategory.lowercased() {
        case "waist", "abs", "abdominals":       return "figure.core.training"
        case "back":                              return "figure.rower"
        case "chest":                             return "figure.run"
        case "shoulders":                         return "figure.strengthtraining.traditional"
        case "upper arms", "biceps", "triceps":  return "dumbbell"
        case "upper legs", "lower legs",
             "quadriceps", "hamstrings",
             "glutes", "calves":                 return "figure.walk"
        case "cardio", "full body":              return "figure.mixed.cardio"
        default:                                 return "figure.strengthtraining.traditional"
        }
    }

    var instructionText: String {
        instructions?.en ?? instructions?.tr ?? "No instructions available."
    }
}

struct ExerciseInstructions: Hashable, Codable {
    let en: String?
    let tr: String?
}
