import FirebaseFirestore

struct Clinic: Identifiable, Hashable, Codable{
    @DocumentID var id: String?
    let name: String
    let address: String
    let rating: Double
    let imageUrl: String
}
