import FirebaseFirestore

struct Highlight: Identifiable, Codable {
    @DocumentID var id: String?
    let title: String
    let imageName: String
}

