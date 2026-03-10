import Foundation

enum MoroccoCity: String, CaseIterable, Codable, Identifiable {
    case marrakesh
    case casablanca
    case fes
    case rabat
    case chefchaouen
    case tangier

    var id: String { rawValue }

    var title: String {
        switch self {
        case .marrakesh:
            return "Marrakesh"
        case .casablanca:
            return "Casablanca"
        case .fes:
            return "Fes"
        case .rabat:
            return "Rabat"
        case .chefchaouen:
            return "Chefchaouen"
        case .tangier:
            return "Tangier"
        }
    }
}

enum Mood: String, CaseIterable, Codable, Identifiable {
    case inspired
    case calm
    case happy
    case excited

    var id: String { rawValue }
}

struct EntryReflection: Codable, Equatable {
    var whatWasTheHighlightOfYourDay: String
    var oneThingYouLearnedToday: String
}

struct JournalEntryNote: Identifiable, Codable, Equatable {
    var id: UUID = UUID()
    var text: String
    var createdAt: Date = Date()
}

struct PhotoAsset: Identifiable, Codable, Equatable {
    var id: UUID = UUID()
    var reference: String
    var createdAt: Date = Date()
}

struct AudioAsset: Identifiable, Codable, Equatable {
    var id: UUID = UUID()
    var filePath: String
    var duration: TimeInterval?
    var createdAt: Date = Date()
}

struct JournalEntry: Identifiable, Codable, Equatable {
    static let country = "Morocco"

    var id: UUID = UUID()
    var city: MoroccoCity
    var date: Date
    var temperatureC: Int?
    var mood: Mood
    var notes: [JournalEntryNote]
    var photos: [PhotoAsset]
    var audio: AudioAsset?
    var reflection: EntryReflection?
    var createdAt: Date = Date()
    var updatedAt: Date = Date()

    init(
        city: MoroccoCity,
        date: Date,
        temperatureC: Int? = nil,
        mood: Mood,
        notes: [JournalEntryNote] = [],
        photos: [PhotoAsset] = [],
        audio: AudioAsset? = nil,
        reflection: EntryReflection? = nil
    ) {
        self.city = city
        self.date = date
        self.temperatureC = temperatureC
        self.mood = mood
        self.notes = Array(notes.prefix(50))
        self.photos = Array(photos.prefix(5))
        self.audio = audio
        self.reflection = reflection
    }
}
