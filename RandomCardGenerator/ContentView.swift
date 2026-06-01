import SwiftUI
internal import Combine

struct ContentView: View {
    
    let itemNames = ["Elden Ring", "Minecraft", "Cyberpunk 2077",
                     "Stardew Valley", "Doom Eternal", "Hades"]
    
    let itemIcons = ["flame.fill", "cube.fill", "cpu",
                     "leaf.fill", "shield.fill", "flame"]
    
    let itemDescriptions = [
        "A challenging action RPG set in a vast open world filled with mystery.",
        "A sandbox game about placing blocks and going on adventures.",
        "An open-world action-adventure story set in Night City.",
        "You inherited your grandfathers old farm. Time to start new life!",
        "Raze Hell and stop the destruction of humanity in fast combat.",
        "A rogue-like dungeon crawler where you defy the god of the dead."
    ]
    
    let itemRatings = [5, 2, 4, 1, 5, 4]
    
    @State var currentIndex = 0
    @State var tapCount = 0
    @State var favorites: [Int] = []
    @State var autoShuffle = false
    
    let timer = Timer.publish(every: 2, on: .main, in: .common).autoconnect()
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [.blue.opacity(0.3), .purple.opacity(0.3)],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
            .ignoresSafeArea()
            
            VStack(spacing: 15) {
                
                Spacer()
                
                HStack {
                    Spacer()
                    Button {
                        if favorites.contains(currentIndex) {
                            var newFavorites: [Int] = []
                            for i in favorites {
                                if i != currentIndex {
                                    newFavorites.append(i)
                                }
                            }
                            favorites = newFavorites
                        } else {
                            favorites.append(currentIndex)
                        }
                    } label: {
                        if favorites.contains(currentIndex) {
                            Image(systemName: "heart.fill")
                        } else {
                            Image(systemName: "heart")
                        }
                    }
                }
                .padding()
                
                Image(systemName: itemIcons[currentIndex])
                    .font(.system(size: 80))
                
                Text(itemNames[currentIndex])
                    .font(.title)
                    .bold()
                
                Divider()
                    .padding(.horizontal)
                
                Text(itemDescriptions[currentIndex])
                    .font(.body)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                
                Text("Difficulty:")
                    .font(.headline)
                
                if itemRatings[currentIndex] == 0 {
                    Text("Not rated yet")
                } else {
                    Text(String(repeating: "🎮", count: itemRatings[currentIndex]))
                }
                
                Spacer()
                
                Toggle("Auto-Shuffle", isOn: $autoShuffle)
                    .padding(.horizontal, 35)
                
                Button {
                    var newIndex: Int
                    repeat {
                        newIndex = Int.random(in: 0..<itemNames.count)
                    } while newIndex == currentIndex
                    
                    currentIndex = newIndex
                    tapCount = tapCount + 1
                } label: {
                    Text("Surprise Me!")
                        .padding(.horizontal, 25)
                        .padding(.vertical, 10)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }
                
                Text("Cards explored: \(tapCount)")
                    .font(.caption)
                    .padding(.bottom)
            }
        }
        .onReceive(timer) { _ in
            if autoShuffle == true {
                var newIndex: Int
                repeat {
                    newIndex = Int.random(in: 0..<itemNames.count)
                } while newIndex == currentIndex
                
                currentIndex = newIndex
                tapCount = tapCount + 1
            }
        }
    }
}

#Preview {
    ContentView()
}
