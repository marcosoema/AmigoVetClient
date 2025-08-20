import SwiftUI

struct LoginView: View {
    @ObservedObject var authVM: AuthViewModel
    @Environment(\.dismiss) var dismiss
    @State private var email = ""
    @State private var password = ""

    var body: some View {
        VStack(spacing: 20) {
            Spacer()
            
            Text("AmigoVet")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(.green)
            
            Text("Faça login para continuar")
                .font(.subheadline)
                .foregroundColor(.gray)
            
            VStack(spacing: 16) {
                TextField("Email", text: $email)
                    .textFieldStyle(.roundedBorder)
                    .autocapitalization(.none)
                    .keyboardType(.emailAddress)
                
                SecureField("Senha", text: $password)
                    .textFieldStyle(.roundedBorder)
            }
            .padding(.horizontal)
            
            Button(action: {
                authVM.signInWithEmail(email: email, password: password)
            }) {
                Text("Entrar")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .padding(.horizontal)
            
            Button(action: {
                authVM.signInWithGoogle()
            }) {
                HStack {
                    Image(systemName: "globe")
                    Text("Login com Google")
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.red)
                .foregroundColor(.white)
                .cornerRadius(10)
            }
            .padding(.horizontal)
            
            NavigationLink(destination: SignUp(authVM: authVM)) {
                Text("Ainda não tem conta?")
                    .foregroundColor(.blue)
                    .underline()
            }
            
            Spacer()
        }
        .onChange(of: authVM.isLoggedIn) { loggedIn in
            if loggedIn {
                dismiss() // fecha a tela de login
            }
        }
        .padding()
    }
}

