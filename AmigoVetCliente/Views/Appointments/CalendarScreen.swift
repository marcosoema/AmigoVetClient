import SwiftUI

struct CalendarScreen: View {
    @State var title: String
    @State private var selectedDate: Date = Date()
    @State private var selectedTime: String? = nil
    @State private var showAlert = false
    @State private var navigateToConfirmation = false

    let availableTimes: [String] = [
        "09:00hs", "09:30hs", "10:00hs", "10:30hs",
        "11:00hs", "11:30hs", "14:00hs", "14:30hs",
        "15:00hs", "15:30hs", "16:00hs", "16:30hs"
    ]

    var body: some View {
        VStack(spacing: 20) {
            Text(title)
                .font(.title)
                .foregroundColor(.green)
                .padding(.top, 30)

            // DatePicker com restrição para não selecionar datas passadas
            DatePicker(
                "Escolha a data",
                selection: $selectedDate,
                in: Date()..., // só permite hoje em diante
                displayedComponents: [.date]
            )
            .datePickerStyle(GraphicalDatePickerStyle())
            .environment(\.locale, Locale(identifier: "pt_BR")) // <- Força português
            .tint(.green) // deixa as setas e dia selecionado em verde
            .padding()

            // Horários
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(availableTimes, id: \.self) { time in
                        Text(time)
                            .frame(width: 70, height: 40)
                            .background(selectedTime == time ? Color.green : Color(.systemGray6))
                            .foregroundColor(selectedTime == time ? .white : .primary)
                            .cornerRadius(8)
                            .onTapGesture {
                                selectedTime = time
                            }
                    }
                }
                .padding()
            }

            // Botão confirmar
            Button(action: {
                if selectedTime == nil {
                    showAlert = true
                } else {
                    navigateToConfirmation = true
                }
            }) {
                Text("Confirmar Agendamento")
                    .frame(maxWidth: .infinity, minHeight: 50)
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                    .padding()
            }
            .alert("Selecione um horário antes de continuar", isPresented: $showAlert) {
                Button("OK", role: .cancel) {}
            }

            Spacer()
        }
        .navigationDestination(isPresented: $navigateToConfirmation, destination: {
            Finish()
            EmptyView()
                  .hidden()
        })
       // .navigationTitle("Agendar")
        .navigationBarTitleDisplayMode(.inline)
        
    }
}

struct Finish: View {
    var body: some View {
        Text("✅ Agendamento finalizado com sucesso!")
    }
}
