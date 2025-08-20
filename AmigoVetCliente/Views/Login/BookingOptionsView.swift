import SwiftUI

struct BookingOptionsView: View {
    @ObservedObject var authVM: AuthViewModel
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var isLoading = false
    @State private var name = ""
    @State private var showLoginView = false  // <- controla navegação para login
    
    var body: some View {
        VStack(spacing: 16) {
            Text("Escolha como se cadastrar")
                .font(.headline)
                .padding(.top)

            // Email
            TextField("Email", text: $email)
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled(true)
                .textFieldStyle(.roundedBorder)

            // Senha
            SecureField("Senha", text: $password)
                .textFieldStyle(.roundedBorder)

            // Botão: Email
            Button {
                guard !email.isEmpty, !password.isEmpty else { return }
                isLoading = true
                authVM.registerWithEmail(email: email, password: password, name: name) { success in
                    isLoading = false
                    if !success {
                        print("❌ Erro ao cadastrar usuário com email")
                    } else {
                        print("✅ Usuário cadastrado com sucesso")
                    }
                }
            } label: {
                HStack {
                    Image(systemName: "envelope.fill")
                    Text("Cadastrar com Email")
                        .fontWeight(.medium)
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(12)
            }
            .disabled(isLoading)
            
            // Botão: Google
            Button {
                isLoading = true
                authVM.signInWithGoogle()
                isLoading = false
            } label: {
                HStack {
                    Image(systemName: "globe")
                    Text("Cadastrar com Google")
                        .fontWeight(.medium)
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.red)
                .foregroundColor(.white)
                .cornerRadius(12)
            }
            .disabled(isLoading)

            // 🔹 Botão para já tenho conta
            Button {
                showLoginView = true
            } label: {
                Text("Já tenho email cadastrado")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundColor(.blue)
            }
            .padding(.top, 12)
            .sheet(isPresented: $showLoginView) {
                LoginView(authVM: authVM) // abre a tela de login
            }

            if isLoading { ProgressView().padding(.top, 8) }

            Spacer(minLength: 0)
        }
        .padding()
        .presentationDetents([.medium, .large])
    }
}

