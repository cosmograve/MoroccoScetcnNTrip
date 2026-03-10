import Foundation

enum AppCountry: String, CaseIterable, Codable, Identifiable {
    case morocco
    case turkey
    case egypt
    case uae
    case saudiArabia

    var id: String { rawValue }

    var title: String {
        switch self {
        case .morocco:
            return "Morocco"
        case .turkey:
            return "Turkey"
        case .egypt:
            return "Egypt"
        case .uae:
            return "UAE"
        case .saudiArabia:
            return "Saudi Arabia"
        }
    }
}

enum AppCity: String, CaseIterable, Codable, Identifiable {
    case marrakesh
    case casablanca
    case fes
    case rabat
    case chefchaouen
    case tangier
    case istanbul
    case cappadocia
    case izmir
    case antalya
    case ankara
    case cairo
    case alexandria
    case giza
    case luxor
    case aswan
    case dubai
    case abuDhabi
    case sharjah
    case rasAlKhaimah
    case ajman
    case riyadh
    case jeddah
    case mecca
    case medina
    case alUla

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
        case .istanbul:
            return "Istanbul"
        case .cappadocia:
            return "Cappadocia"
        case .izmir:
            return "Izmir"
        case .antalya:
            return "Antalya"
        case .ankara:
            return "Ankara"
        case .cairo:
            return "Cairo"
        case .alexandria:
            return "Alexandria"
        case .giza:
            return "Giza"
        case .luxor:
            return "Luxor"
        case .aswan:
            return "Aswan"
        case .dubai:
            return "Dubai"
        case .abuDhabi:
            return "Abu Dhabi"
        case .sharjah:
            return "Sharjah"
        case .rasAlKhaimah:
            return "Ras Al Khaimah"
        case .ajman:
            return "Ajman"
        case .riyadh:
            return "Riyadh"
        case .jeddah:
            return "Jeddah"
        case .mecca:
            return "Mecca"
        case .medina:
            return "Medina"
        case .alUla:
            return "AlUla"
        }
    }

    var country: AppCountry {
        switch self {
        case .marrakesh, .casablanca, .fes, .rabat, .chefchaouen, .tangier:
            return .morocco
        case .istanbul, .cappadocia, .izmir, .antalya, .ankara:
            return .turkey
        case .cairo, .alexandria, .giza, .luxor, .aswan:
            return .egypt
        case .dubai, .abuDhabi, .sharjah, .rasAlKhaimah, .ajman:
            return .uae
        case .riyadh, .jeddah, .mecca, .medina, .alUla:
            return .saudiArabia
        }
    }

    static func cities(for country: AppCountry) -> [AppCity] {
        allCases.filter { $0.country == country }
    }

    static func defaultCity(for country: AppCountry) -> AppCity {
        cities(for: country).first ?? .marrakesh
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
    var id: UUID = UUID()
    var country: AppCountry
    var city: AppCity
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
        country: AppCountry,
        city: AppCity,
        date: Date,
        temperatureC: Int? = nil,
        mood: Mood,
        notes: [JournalEntryNote] = [],
        photos: [PhotoAsset] = [],
        audio: AudioAsset? = nil,
        reflection: EntryReflection? = nil
    ) {
        self.country = country
        self.city = city
        self.date = date
        self.temperatureC = temperatureC
        self.mood = mood
        self.notes = Array(notes.prefix(50))
        self.photos = Array(photos.prefix(5))
        self.audio = audio
        self.reflection = reflection
    }

    enum CodingKeys: String, CodingKey {
        case id
        case country
        case city
        case date
        case temperatureC
        case mood
        case notes
        case photos
        case audio
        case reflection
        case createdAt
        case updatedAt
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decodeIfPresent(UUID.self, forKey: .id) ?? UUID()
        city = try container.decode(AppCity.self, forKey: .city)
        country = try container.decodeIfPresent(AppCountry.self, forKey: .country) ?? city.country
        date = try container.decode(Date.self, forKey: .date)
        temperatureC = try container.decodeIfPresent(Int.self, forKey: .temperatureC)
        mood = try container.decode(Mood.self, forKey: .mood)
        notes = try container.decodeIfPresent([JournalEntryNote].self, forKey: .notes) ?? []
        photos = try container.decodeIfPresent([PhotoAsset].self, forKey: .photos) ?? []
        audio = try container.decodeIfPresent(AudioAsset.self, forKey: .audio)
        reflection = try container.decodeIfPresent(EntryReflection.self, forKey: .reflection)
        createdAt = try container.decodeIfPresent(Date.self, forKey: .createdAt) ?? Date()
        updatedAt = try container.decodeIfPresent(Date.self, forKey: .updatedAt) ?? Date()
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(country, forKey: .country)
        try container.encode(city, forKey: .city)
        try container.encode(date, forKey: .date)
        try container.encodeIfPresent(temperatureC, forKey: .temperatureC)
        try container.encode(mood, forKey: .mood)
        try container.encode(notes, forKey: .notes)
        try container.encode(photos, forKey: .photos)
        try container.encodeIfPresent(audio, forKey: .audio)
        try container.encodeIfPresent(reflection, forKey: .reflection)
        try container.encode(createdAt, forKey: .createdAt)
        try container.encode(updatedAt, forKey: .updatedAt)
    }
}
