import SwiftUI

struct SignUp: View {
    @ObservedObject var authVM: AuthViewModel
    @Environment(\.dismiss) var dismiss
    @State private var name = ""
    @State private var email = ""
    @State private var password = ""

    var body: some View {
        VStack(spacing: 20) {
            Spacer()
            
            Text("Criar Conta")
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(.green)
            
            VStack(spacing: 16) {
                TextField("Nome", text: $name)
                    .textFieldStyle(.roundedBorder)
                
                TextField("Email", text: $email)
                    .textFieldStyle(.roundedBorder)
                    .autocapitalization(.none)
                    .keyboardType(.emailAddress)
                
                SecureField("Senha", text: $password)
                    .textFieldStyle(.roundedBorder)
            }
            .padding(.horizontal)
            
            Button(action: {
                authVM.registerWithEmail(email: email, password: password, name: name) { success in
                    if success {
                        dismiss() // fecha a tela após criar conta
                    }
                }
            }) {
                Text("Criar Conta")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .padding(.horizontal)
            
            Spacer()
        }
        .padding()
    }
}

