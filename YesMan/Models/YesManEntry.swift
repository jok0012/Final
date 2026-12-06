import Foundation
import FirebaseFirestore

// MARK: - Entry Type

enum EntryType: String, Codable, CaseIterable, Identifiable {
    case text
    case voice
    case photo
    
    var id: String {
        rawValue
    }
    
    var displayName: String {
        switch self {
        case .text:
            return "Text Question"
        case .voice:
            return "Voice Question"
        case .photo:
            return "Photo Approval"
        }
    }
    
    var icon: String {
        switch self {
        case .text:
            return "text.bubble.fill"
        case .voice:
            return "mic.fill"
        case .photo:
            return "photo.fill"
        }
    }
}

// MARK: - Yes Man Entry

struct YesManEntry: Identifiable, Codable {
    
    @DocumentID var id: String?
    
    var userId: String
    var type: EntryType
    
    var question: String?
    var response: String
    
    // Local media storage paths
    
    var imageStoragePath: String?
    var audioStoragePath: String?
    
    var notes: String = ""
    var isFavorite: Bool = false
    
    var createdAt: Date = Date()
    var updatedAt: Date = Date()
    
    // MARK: - Display Title
    
    var title: String {
        switch type {
        case .text:
            return question ?? "Text Question"
        case .voice:
            return question ?? "Voice Recording"
        case .photo:
            return "Photo Approval"
        }
    }
    
    // MARK: - Formatted Date
    
    var formattedDate: String {
        createdAt.formatted(
            date: .abbreviated,
            time: .shortened
        )
    }
    
    // MARK: - Search
    
    func matchesSearch(_ searchText: String) -> Bool {
        let query = searchText.trimmingCharacters(
            in: .whitespacesAndNewlines
        )
        
        guard !query.isEmpty else {
            return true
        }
        
        return title.localizedCaseInsensitiveContains(query)
            || response.localizedCaseInsensitiveContains(query)
            || notes.localizedCaseInsensitiveContains(query)
            || type.displayName.localizedCaseInsensitiveContains(query)
    }
}
