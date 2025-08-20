//
//  CategoryScrollView.swift
//  AmigoVetClient
//
//  Created by Marcos Araujo on 15/08/25.
//
import SwiftUI
struct CategoryScrollView: View {
    var categories: [Category]
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 16) {
                ForEach(categories) { category in
                    VStack {
                        Image(systemName: category.icon)
                            .font(.system(size: 24))
                            .foregroundColor(.white)
                            .frame(width: 50, height: 50)
                            .background(Color.green)
                            .cornerRadius(25)
                        Text(category.name)
                            .font(.caption)
                            .foregroundColor(.primary)
                    }
                }
            }
            .padding(.horizontal)
        }
    }
}

