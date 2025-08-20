
import SwiftUI

struct HighlightsView: View {
    let highlights: [Highlight]

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 16) {
                ForEach(highlights) { highlight in
                    VStack {
                        Image(highlight.imageName)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 250, height: 140)
                            .clipped()
                            .cornerRadius(12)
                            .shadow(radius: 4)
                        
                        Text(highlight.title)
                            .font(.headline)
                            .foregroundColor(.primary)
                            .lineLimit(1)
                    }
                }
            }
            .padding(.horizontal)
        }
    }
}

