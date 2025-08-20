import SwiftUI
import FirebaseCore
import FirebaseAuth
import GoogleSignIn
import GoogleSignInSwift

struct ContentView: View {
    @State private var userName: String = "Não logado"
    
    var body: some View {
        VStack(spacing: 20) {
            // Botão do Google
            GoogleSignInButton {
                signInWithGoogle()
            }
            .frame(height: 50)
            .padding()
            
            // Exibe o nome do usuário
            Text("Usuário: \(userName)")
                .font(.headline)
        }
    }
    
    // Função de login
    func signInWithGoogle() {
        guard let clientID = FirebaseApp.app()?.options.clientID else { return }
        
        let config = GIDConfiguration(clientID: clientID)
        GIDSignIn.sharedInstance.configuration = config
        
        // Pega a cena atual para exibir o pop-up do Google
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let rootViewController = windowScene.windows.first?.rootViewController else {
            return
        }
        
        GIDSignIn.sharedInstance.signIn(withPresenting: rootViewController) { result, error in
            if let error = error {
                print("Erro ao logar com Google: \(error.localizedDescription)")
                return
            }
            
            guard let user = result?.user,
                  let idToken = user.idToken else {
                return
            }
            
            let credential = GoogleAuthProvider.credential(withIDToken: idToken.tokenString,
                                                           accessToken: user.accessToken.tokenString)
            
            Auth.auth().signIn(with: credential) { authResult, error in
                if let error = error {
                    print("Erro no Firebase: \(error.localizedDescription)")
                    return
                }
                
                // Atualiza o nome do usuário logado
                if let name = authResult?.user.displayName {
                    userName = name
                }
            }
        }
    }
}

