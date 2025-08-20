
import SwiftUI
struct ClinicCard: View {
    var clinic: Clinic
    
    var body: some View {
        HStack(spacing: 16) {
            Image(clinic.imageUrl)
                .resizable()
                .scaledToFill()
                .frame(width: 80, height: 80)
                .cornerRadius(10)
            
            VStack(alignment: .leading, spacing: 5) {
                Text(clinic.name)
                    .font(.headline)
                Text(clinic.address)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                HStack {
                    Image(systemName: "star.fill")
                        .foregroundColor(.yellow)
                    Text("\(clinic.rating, specifier: "%.1f")")
                        .font(.subheadline)
                }
            }
            Spacer()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: .gray.opacity(0.2), radius: 5, x: 0, y: 3)
    }
}

