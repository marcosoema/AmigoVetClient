import SwiftUI

struct HomeView: View {
    @EnvironmentObject var authVM: AuthViewModel
    @EnvironmentObject var homeViewModel: HomeViewModel
    @State private var showMenu = false // controla o menu lateral
   
    var body: some View {
        ZStack {
            // Conteúdo principal
            ScrollView {
                VStack(spacing: 20) {
                    // Cabeçalho
                    HStack {
                        Button(action: {
                            withAnimation {
                                showMenu.toggle()
                            }
                        }) {
                            Image(systemName: "line.horizontal.3")
                                .font(.title2)
                                .foregroundColor(.green)
                        }
                        
                        Text("AmigoVet")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                        
                        Spacer()
                        
                        Image(systemName: "pawprint.fill")
                            .font(.title)
                            .foregroundColor(.green)
                    }
                    .padding(.horizontal)

                    // Busca
                    HStack {
                        Image(systemName: "magnifyingglass")
                        TextField("Buscar clínicas, serviços...", text: .constant(""))
                            .textFieldStyle(.roundedBorder)
                    }
                    .padding(.horizontal)

                    // Categorias
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 16) {
                            ForEach(homeViewModel.category) { category in
                                VStack {
                                    Image(systemName: category.icon)
                                        .font(.largeTitle)
                                        .foregroundColor(.white)
                                        .frame(width: 60, height: 60)
                                        .background(Color.green)
                                        .cornerRadius(12)
                                    Text(category.name)
                                        .font(.caption)
                                }
                            }
                        }
                        .padding(.horizontal)
                    }

                    // Destaques
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 16) {
                            ForEach(homeViewModel.items) { highlight in
                                ZStack(alignment: .bottomLeading) {
                                    AsyncImage(url: URL(string: highlight.imageName)) { image in
                                        image
                                            .resizable()
                                            .scaledToFill()
                                    } placeholder: {
                                        ProgressView()
                                    }
                                    .frame(width: 300, height: 150)
                                    .cornerRadius(12)

                                    LinearGradient(
                                        colors: [.black.opacity(0.6), .clear],
                                        startPoint: .bottom,
                                        endPoint: .center
                                    )
                                    .cornerRadius(12)

                                    Text(highlight.title)
                                        .font(.subheadline)
                                        .fontWeight(.semibold)
                                        .foregroundColor(.white)
                                        .padding(8)
                                }
                            }
                        }
                        .padding(.horizontal)
                    }

                    // Clínicas
                    VStack(spacing: 16) {
                        ForEach(homeViewModel.clinic) { clinic in
                            NavigationLink(value: clinic) {
                                HStack {
                                    AsyncImage(url: URL(string: clinic.imageUrl)) { image in
                                        image.resizable().scaledToFill()
                                    } placeholder: {
                                        ProgressView()
                                    }
                                    .frame(width: 80, height: 80)
                                    .cornerRadius(8)

                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(clinic.name)
                                            .font(.headline)
                                        Text(clinic.address)
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                        HStack {
                                            Image(systemName: "star.fill")
                                                .foregroundColor(.yellow)
                                            Text(String(format: "%.1f", clinic.rating))
                                                .font(.caption)
                                        }
                                    }
                                    Spacer()
                                }
                                .padding()
                                .background(Color.white)
                                .cornerRadius(12)
                                .shadow(radius: 2)
                                .padding(.horizontal)
                            }
                        }
                    }
                }
                .padding(.vertical)
            }
            .navigationDestination(for: Clinic.self) { clinic in
                ClinicDetailView(clinic: clinic, authVM: authVM)
            }
            .background(Color(UIColor.systemGroupedBackground).ignoresSafeArea())
            .onAppear{
                homeViewModel.fetchHighlights()
                homeViewModel.fetchClinics()
                homeViewModel.fetchCategories()
            }
            
            // Overlay para fechar menu ao clicar fora
            if showMenu {
                Color.black.opacity(0.3)
                    .ignoresSafeArea()
                    .onTapGesture {
                        withAnimation {
                            showMenu = false
                        }
                    }
            }
            // Menu lateral
            HStack {
                if showMenu {
                    VStack(alignment: .leading, spacing: 25) {
                        
                        // Header com saudação
                        if authVM.isLoggedIn {
                            VStack(alignment: .leading, spacing: 16) {
                                Text("Olá, \(authVM.userName)")
                                    .font(.title3)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.white)
                                    .padding(.top, 40)

                                NavigationLink(destination: Text("Perfil")) {
                                    Label("Perfil", systemImage: "person.fill")
                                }
                                .foregroundColor(.white)

                                NavigationLink(destination: Text("Favoritos")) {
                                    Label("Favoritos", systemImage: "heart.fill")
                                }
                                .foregroundColor(.white)

                                NavigationLink(destination: Text("Configurações")) {
                                    Label("Configurações", systemImage: "gear")
                                }
                                .foregroundColor(.white)
                            }
                        } else {
                            NavigationLink(destination: LoginView(authVM: authVM)) {
                                Text("Acesse sua conta")
                                    .font(.title3)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.white)
                                    .padding(.top, 40)
                            }
                        }

                        Divider().background(Color.white.opacity(0.6))
                        
                       
                        if authVM.isLoggedIn {
                            Divider().background(Color.white.opacity(0.6))
                            Button(action: {
                                authVM.signOut()
                            }) {
                                Label("Sair", systemImage: "arrow.backward.square")
                                    .font(.headline)
                                    .foregroundColor(.red)
                            }
                        }
                        
                        Spacer()
                    }
                    .frame(width: 260)
                    .padding(.horizontal, 16)
                    .background(
                        LinearGradient(
                            colors: [Color.green.opacity(0.95), Color.green.opacity(0.6)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .edgesIgnoringSafeArea(.all)
                    .transition(.move(edge: .leading))
                    .shadow(radius: 5)
                }
                Spacer()
            }
            .zIndex(1)

        }
    }
}

