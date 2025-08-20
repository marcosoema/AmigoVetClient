import Foundation
import SwiftUI
import FirebaseCore
import FirebaseAuth
import GoogleSignIn
import GoogleSignInSwift
import UIKit

class AuthViewModel: ObservableObject {
    @Published var isLoggedIn: Bool = false
    @Published var userName: String = ""
    @Published var isAuthenticated: Bool = false
    @Published var currentUser: User? = Auth.auth().currentUser

    // MARK: - Helper para pegar o view controller ativo
    private func topViewController(base: UIViewController? = UIApplication.shared
        .connectedScenes
        .compactMap { $0 as? UIWindowScene }
        .flatMap { $0.windows }
        .first { $0.isKeyWindow }?
        .rootViewController) -> UIViewController? {

        if let nav = base as? UINavigationController {
            return topViewController(base: nav.visibleViewController)
        }

        if let tab = base as? UITabBarController {
            return topViewController(base: tab.selectedViewController)
        }

        if let presented = base?.presentedViewController {
            return topViewController(base: presented)
        }

        return base
    }

    // MARK: - Login com Google
    func signInWithGoogle() {
        guard let clientID = FirebaseApp.app()?.options.clientID else { return }
        let config = GIDConfiguration(clientID: clientID)
        GIDSignIn.sharedInstance.configuration = config

        // Usa o helper da própria ViewModel
        guard let rootVC = topViewController() else {
            print("Erro: não encontrou view controller")
            return
        }

        GIDSignIn.sharedInstance.signIn(withPresenting: rootVC) { result, error in
            if let error = error {
                print("Erro ao logar com Google: \(error.localizedDescription)")
                return
            }

            guard let user = result?.user, let idToken = user.idToken else { return }

            let credential = GoogleAuthProvider.credential(
                withIDToken: idToken.tokenString,
                accessToken: user.accessToken.tokenString
            )

            Auth.auth().signIn(with: credential) { authResult, error in
                if let error = error {
                    print("Erro no Firebase: \(error.localizedDescription)")
                    return
                }

                DispatchQueue.main.async {
                    self.isLoggedIn = true
                    self.userName = authResult?.user.displayName ?? "Usuário"
                    self.isAuthenticated = true
                }
            }
        }
    }

    // MARK: - Login por Email
    func signInWithEmail(email: String, password: String) {
        Auth.auth().signIn(withEmail: email, password: password) { [weak self] result, error in
            if let error = error {
                print("Erro login Email: \(error.localizedDescription)")
            } else {
                DispatchQueue.main.async {
                    self?.isLoggedIn = true
                    self?.userName = result?.user.displayName ?? "Usuário"
                    self?.isAuthenticated = true
                }
            }
        }
    }

    // MARK: - Cadastro por Email
    func registerWithEmail(email: String, password: String, name: String, completion: @escaping (Bool) -> Void) {
        Auth.auth().createUser(withEmail: email, password: password) { [weak self] result, error in
            if let error = error {
                print("Erro ao cadastrar: \(error.localizedDescription)")
                completion(false)
                return
            }

            guard let user = result?.user else {
                completion(false)
                return
            }

            let changeRequest = user.createProfileChangeRequest()
            changeRequest.displayName = name
            changeRequest.commitChanges { error in
                if let error = error {
                    print("Erro ao salvar nome: \(error.localizedDescription)")
                }

                DispatchQueue.main.async {
                    self?.currentUser = Auth.auth().currentUser
                    self?.isLoggedIn = true
                    self?.userName = name
                    self?.isAuthenticated = true
                    completion(true)
                }
            }
        }
    }

    // MARK: - Logout
    func signOut() {
        do {
            try Auth.auth().signOut()
            DispatchQueue.main.async {
                self.isLoggedIn = false
                self.userName = ""
                self.isAuthenticated = false
            }
        } catch {
            print("Erro ao deslogar: \(error.localizedDescription)")
        }
    }
}

