import Foundation
import FirebaseFirestore
struct Category: Identifiable, Decodable {
    @DocumentID var id: String?
    let name: String
    let icon: String
}

