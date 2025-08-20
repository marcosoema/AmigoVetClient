import Foundation
import FirebaseFirestore
class HomeViewModel: ObservableObject {
    @Published var items: [Highlight] = []
    @Published var clinic: [Clinic] = []
    @Published var category: [Category] = []
    func fetchHighlights() {
        let db = Firestore.firestore()
        db.collection("highlights").addSnapshotListener { querySnapshot, error in
            if let error = error {
                print("Error getting highlights: \(error)")
            } else {
                self.items = querySnapshot?.documents.compactMap { document in
                    try? document.data(as: Highlight.self)
                } ?? []
            }
        }
    }

    func fetchClinics() {
        let db = Firestore.firestore()
        db.collection("clinics").addSnapshotListener { querySnapshot, error in
            if let error = error {
                print("Error getting clinics: \(error)")
            } else {
                self.clinic = querySnapshot?.documents.compactMap { document in
                    try? document.data(as: Clinic.self)
                } ?? []
            }
        }
    }
    
    func fetchCategories() {
        let db = Firestore.firestore()
        db.collection("categories").addSnapshotListener { querySnapshot, error in
            if let error = error {
                print("Error getting clinics: \(error)")
            } else {
                self.category = querySnapshot?.documents.compactMap { document in
                    try? document.data(as: Category.self)
                } ?? []
            }
        }
    }
}


