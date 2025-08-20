
import SwiftUI

struct ClinicDetailView: View {
    let clinic: Clinic
    @ObservedObject var authVM: AuthViewModel
    @State private var showBookingOptions = false
    @State private var navigateToCalendar = false

    var body: some View {
        VStack(spacing: 20) {
            AsyncImage(url: URL(string: clinic.imageUrl)) { image in
                image.resizable().scaledToFill()
            }
            placeholder: {
                ProgressView()
                    
            }
            .frame(width: 350,height: 200)
            .cornerRadius(12)
            .padding()

            VStack(alignment: .leading, spacing: 8) {
                Text(clinic.name)
                    .font(.title)
                    .fontWeight(.bold)
                Text(clinic.address)
                    .foregroundColor(.secondary)
                HStack {
                    Image(systemName: "star.fill")
                        .foregroundColor(.yellow)
                    Text(String(format: "%.1f", clinic.rating))
                        .font(.subheadline)
                }
            }
            .padding(.horizontal)

            Spacer()

            Button(action: {
                if authVM.isLoggedIn {
                    navigateToCalendar = true
                } else {
                    showBookingOptions = true
                }
            }) {
                Text("Agendar Consulta")
                    .frame(maxWidth: .infinity, minHeight: 50)
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                    .padding(.horizontal)
            }

            // Sheet para cadastro/login
            .sheet(isPresented: $showBookingOptions) {
                BookingOptionsView(authVM: authVM)
            }

            Spacer()
        }
        .padding()
        .navigationTitle("Detalhes da Clínica")
        .navigationBarTitleDisplayMode(.inline)
        //  NavigationDestination programático para CalendarScreen
        .navigationDestination(isPresented: $navigateToCalendar){
            CalendarScreen(title: clinic.name)
        }
    }
}
