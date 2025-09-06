import SwiftUI

// MARK: - Dating Profile Model
struct DatingProfile {
    let id = UUID()
    let name: String
    let age: Int
    let location: String
    let bio: String
    let relationshipType: String
    let height: String
    let education: String
    let consciousnessCompatibility: Int
    let isActive: Bool
    let lastActive: String
}

// Sample dating profiles
let sampleProfiles: [DatingProfile] = [
    DatingProfile(
        name: "Sarah",
        age: 28,
        location: "2 miles away",
        bio: "Artist seeking deep connections through consciousness and creativity ✨",
        relationshipType: "Looking for relationship",
        height: "5'6\"",
        education: "NYU",
        consciousnessCompatibility: 87,
        isActive: true,
        lastActive: "Active now"
    ),
    DatingProfile(
        name: "Michael",
        age: 32,
        location: "1 mile away", 
        bio: "Entrepreneur exploring consciousness and meaningful relationships 🧠",
        relationshipType: "Open to possibilities",
        height: "6'1\"",
        education: "Stanford",
        consciousnessCompatibility: 92,
        isActive: true,
        lastActive: "Active 2 hours ago"
    )
]

// MARK: - Main Dating App
struct MeetMeDatingApp: View {
    @State private var currentProfileIndex = 0
    @State private var showMatchCelebration = false
    
    var body: some View {
        ZStack {
            // Consciousness dating background
            ConsciousnessBackground()
            
            VStack(spacing: 0) {
                // Header
                HStack {
                    Button(action: {}) {
                        VStack(spacing: 4) {
                            Circle()
                                .fill(Color.orange.opacity(0.3))
                                .frame(width: 44, height: 44)
                                .overlay(
                                    Image(systemName: "arrow.turn.up.right")
                                        .font(.system(size: 18, weight: .medium))
                                        .foregroundColor(.orange)
                                )
                            
                            Text("Your Turn")
                                .font(.system(size: 12, weight: .medium, design: .rounded))
                                .foregroundColor(.white.opacity(0.8))
                        }
                    }
                    
                    Spacer()
                    
                    VStack(spacing: 4) {
                        Text("Meet Me")
                            .font(.system(size: 20, weight: .semibold, design: .rounded))
                            .foregroundColor(.white)
                        
                        Text("Discover")
                            .font(.system(size: 14, weight: .medium, design: .rounded))
                            .foregroundColor(.white.opacity(0.8))
                    }
                    
                    Spacer()
                    
                    Button(action: {}) {
                        VStack(spacing: 4) {
                            Circle()
                                .fill(Color.cyan.opacity(0.3))
                                .frame(width: 44, height: 44)
                                .overlay(
                                    Image(systemName: "star.fill")
                                        .font(.system(size: 18, weight: .medium))
                                        .foregroundColor(.cyan)
                                )
                            
                            Text("Daily Picks")
                                .font(.system(size: 12, weight: .medium, design: .rounded))
                                .foregroundColor(.white.opacity(0.8))
                        }
                    }
                }
                .padding(.horizontal, 24)
                .padding(.top, 20)
                
                Spacer()
                
                // Dating profile card
                if currentProfileIndex < sampleProfiles.count {
                    DatingProfileCard(
                        profile: sampleProfiles[currentProfileIndex],
                        onLike: {
                            withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                                showMatchCelebration = true
                                currentProfileIndex += 1
                            }
                        },
                        onPass: {
                            withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                                currentProfileIndex += 1
                            }
                        },
                        onSuperLike: {
                            withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                                showMatchCelebration = true
                                currentProfileIndex += 1
                            }
                        }
                    )
                    .padding(.horizontal, 20)
                } else {
                    // No more profiles
                    VStack(spacing: 20) {
                        Text("You've seen everyone!")
                            .font(.system(size: 24, weight: .light, design: .rounded))
                            .foregroundColor(.white)
                        
                        Button("Reset Demo") {
                            currentProfileIndex = 0
                        }
                        .foregroundColor(.blue)
                    }
                }
                
                Spacer()
                
                // Bottom navigation
                HStack(spacing: 40) {
                    Button(action: {}) {
                        VStack(spacing: 8) {
                            Circle()
                                .fill(Color.green.opacity(0.3))
                                .frame(width: 50, height: 50)
                                .overlay(
                                    Image(systemName: "heart.circle.fill")
                                        .font(.system(size: 24, weight: .medium))
                                        .foregroundColor(.green)
                                )
                            
                            Text("Matches")
                                .font(.system(size: 14, weight: .medium, design: .rounded))
                                .foregroundColor(.white.opacity(0.8))
                        }
                    }
                    
                    Button(action: {}) {
                        VStack(spacing: 8) {
                            Circle()
                                .fill(Color.purple.opacity(0.3))
                                .frame(width: 50, height: 50)
                                .overlay(
                                    Image(systemName: "person.crop.circle")
                                        .font(.system(size: 24, weight: .medium))
                                        .foregroundColor(.purple)
                                )
                            
                            Text("Profile")
                                .font(.system(size: 14, weight: .medium, design: .rounded))
                                .foregroundColor(.white.opacity(0.8))
                        }
                    }
                    
                    Button(action: {}) {
                        VStack(spacing: 8) {
                            Circle()
                                .fill(Color.blue.opacity(0.3))
                                .frame(width: 50, height: 50)
                                .overlay(
                                    Image(systemName: "crown.fill")
                                        .font(.system(size: 24, weight: .medium))
                                        .foregroundColor(.blue)
                                )
                            
                            Text("Premium")
                                .font(.system(size: 14, weight: .medium, design: .rounded))
                                .foregroundColor(.white.opacity(0.8))
                        }
                    }
                }
                .padding(.bottom, 40)
            }
            
            // Match celebration overlay
            if showMatchCelebration {
                MatchCelebrationView {
                    showMatchCelebration = false
                }
            }
        }
        .preferredColorScheme(.dark)
    }
}

// MARK: - Dating Profile Card
struct DatingProfileCard: View {
    let profile: DatingProfile
    let onLike: () -> Void
    let onPass: () -> Void
    let onSuperLike: () -> Void
    @State private var dragOffset = CGSize.zero
    @State private var showDetails = false
    
    var body: some View {
        VStack(spacing: 0) {
            // Main photo area with overlay info
            ZStack {
                Rectangle()
                    .fill(
                        LinearGradient(
                            colors: [Color.purple.opacity(0.4), Color.pink.opacity(0.3)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(height: 450)
                    .overlay(
                        // Photo placeholder
                        VStack(spacing: 16) {
                            Image(systemName: "person.crop.circle.fill")
                                .font(.system(size: 100))
                                .foregroundColor(.white.opacity(0.4))
                            
                            Text("📸 Photo Goes Here")
                                .font(.system(size: 16, weight: .medium, design: .rounded))
                                .foregroundColor(.white.opacity(0.7))
                        }
                    )
                
                // Profile info overlay
                VStack {
                    Spacer()
                    
                    HStack {
                        VStack(alignment: .leading, spacing: 8) {
                            // Name and age - PROMINENT DATING INFO
                            HStack(spacing: 8) {
                                Text(profile.name)
                                    .font(.system(size: 32, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                                    .shadow(color: .black.opacity(0.5), radius: 4, x: 0, y: 2)
                                
                                Text("\(profile.age)")
                                    .font(.system(size: 28, weight: .medium, design: .rounded))
                                    .foregroundColor(.white.opacity(0.9))
                                    .shadow(color: .black.opacity(0.5), radius: 4, x: 0, y: 2)
                            }
                            
                            // Location and activity status
                            HStack(spacing: 12) {
                                HStack(spacing: 4) {
                                    Image(systemName: "location.fill")
                                        .font(.system(size: 14, weight: .medium))
                                        .foregroundColor(.white.opacity(0.9))
                                    
                                    Text(profile.location)
                                        .font(.system(size: 16, weight: .semibold, design: .rounded))
                                        .foregroundColor(.white.opacity(0.95))
                                }
                                
                                HStack(spacing: 4) {
                                    Circle()
                                        .fill(profile.isActive ? Color.green : Color.orange)
                                        .frame(width: 8, height: 8)
                                    
                                    Text(profile.lastActive)
                                        .font(.system(size: 14, weight: .medium, design: .rounded))
                                        .foregroundColor(.white.opacity(0.9))
                                }
                            }
                            .shadow(color: .black.opacity(0.5), radius: 4, x: 0, y: 2)
                            
                            // Consciousness compatibility - UNIQUE DIFFERENTIATOR
                            HStack(spacing: 8) {
                                Image(systemName: "brain.head.profile")
                                    .font(.system(size: 16, weight: .medium))
                                    .foregroundColor(.cyan)
                                
                                Text("\(profile.consciousnessCompatibility)% Consciousness Match")
                                    .font(.system(size: 14, weight: .bold, design: .rounded))
                                    .foregroundColor(.cyan)
                                
                                Spacer()
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(
                                RoundedRectangle(cornerRadius: 20)
                                    .fill(Color.cyan.opacity(0.3))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 20)
                                            .stroke(Color.cyan.opacity(0.6), lineWidth: 1)
                                    )
                            )
                            .shadow(color: .cyan.opacity(0.3), radius: 8, x: 0, y: 4)
                        }
                        
                        Spacer()
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 20)
                }
            }
            .cornerRadius(20, corners: [.topLeft, .topRight])
            
            // Profile details section
            VStack(spacing: 16) {
                // Bio
                Text(profile.bio)
                    .font(.system(size: 16, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.9))
                    .multilineTextAlignment(.leading)
                    .lineLimit(3)
                    .padding(.horizontal, 20)
                
                // Key dating info
                HStack(spacing: 20) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Looking for")
                            .font(.system(size: 12, weight: .medium, design: .rounded))
                            .foregroundColor(.white.opacity(0.6))
                        
                        Text(profile.relationshipType)
                            .font(.system(size: 14, weight: .semibold, design: .rounded))
                            .foregroundColor(.white)
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Height")
                            .font(.system(size: 12, weight: .medium, design: .rounded))
                            .foregroundColor(.white.opacity(0.6))
                        
                        Text(profile.height)
                            .font(.system(size: 14, weight: .semibold, design: .rounded))
                            .foregroundColor(.white)
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Education")
                            .font(.system(size: 12, weight: .medium, design: .rounded))
                            .foregroundColor(.white.opacity(0.6))
                        
                        Text(profile.education)
                            .font(.system(size: 14, weight: .semibold, design: .rounded))
                            .foregroundColor(.white)
                    }
                    
                    Spacer()
                }
                .padding(.horizontal, 20)
            }
            .padding(.vertical, 20)
        }
        .background(
            RoundedRectangle(cornerRadius: 25)
                .fill(.ultraThinMaterial)
                .overlay(
                    RoundedRectangle(cornerRadius: 25)
                        .stroke(Color.white.opacity(0.2), lineWidth: 1)
                )
        )
        .shadow(color: .purple.opacity(0.3), radius: 20, x: 0, y: 10)
        .scaleEffect(1.0 + abs(dragOffset.width) * 0.0001)
        .rotationEffect(.degrees(dragOffset.width * 0.05))
        .offset(dragOffset)
        .gesture(
            DragGesture()
                .onChanged { value in
                    dragOffset = value.translation
                }
                .onEnded { value in
                    if abs(value.translation.x) > 100 {
                        if value.translation.x > 0 {
                            onLike()
                        } else {
                            onPass()
                        }
                    }
                    
                    withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                        dragOffset = .zero
                    }
                }
        )
        .overlay(
            // Dating action buttons
            VStack {
                Spacer()
                
                HStack(spacing: 20) {
                    // Pass button
                    Button(action: onPass) {
                        Circle()
                            .fill(.ultraThinMaterial)
                            .frame(width: 60, height: 60)
                            .overlay(
                                Image(systemName: "xmark")
                                    .font(.system(size: 24, weight: .bold))
                                    .foregroundColor(.red)
                            )
                            .shadow(color: .red.opacity(0.4), radius: 15, x: 0, y: 5)
                    }
                    
                    // Super like button (Quantum Connection)
                    Button(action: onSuperLike) {
                        Circle()
                            .fill(.ultraThinMaterial)
                            .frame(width: 70, height: 70)
                            .overlay(
                                VStack(spacing: 4) {
                                    Image(systemName: "brain.head.profile")
                                        .font(.system(size: 20, weight: .bold))
                                        .foregroundColor(.cyan)
                                    
                                    Text("QUANTUM")
                                        .font(.system(size: 8, weight: .bold, design: .rounded))
                                        .foregroundColor(.cyan)
                                }
                            )
                            .shadow(color: .cyan.opacity(0.6), radius: 20, x: 0, y: 8)
                    }
                    
                    // Like button
                    Button(action: onLike) {
                        Circle()
                            .fill(.ultraThinMaterial)
                            .frame(width: 60, height: 60)
                            .overlay(
                                Image(systemName: "heart.fill")
                                    .font(.system(size: 24, weight: .bold))
                                    .foregroundColor(.pink)
                            )
                            .shadow(color: .pink.opacity(0.4), radius: 15, x: 0, y: 5)
                    }
                }
                .padding(.bottom, 30)
            }
        )
    }
}

// MARK: - Match Celebration
struct MatchCelebrationView: View {
    let onDismiss: () -> Void
    @State private var showCelebration = false
    
    var body: some View {
        ZStack {
            Color.black.opacity(0.8)
                .ignoresSafeArea()
                .onTapGesture {
                    onDismiss()
                }
            
            VStack(spacing: 32) {
                // Celebration animation
                ZStack {
                    ForEach(0..<12, id: \.self) { index in
                        Image(systemName: "heart.fill")
                            .font(.system(size: 20))
                            .foregroundColor(.pink.opacity(0.8))
                            .offset(
                                x: cos(Double(index) * .pi / 6) * 60,
                                y: sin(Double(index) * .pi / 6) * 60
                            )
                            .scaleEffect(showCelebration ? 1.5 : 0.5)
                            .opacity(showCelebration ? 0.0 : 1.0)
                            .animation(
                                .easeOut(duration: 2)
                                .delay(Double(index) * 0.1),
                                value: showCelebration
                            )
                    }
                    
                    Text("💫")
                        .font(.system(size: 80))
                        .scaleEffect(showCelebration ? 1.2 : 0.8)
                }
                
                VStack(spacing: 16) {
                    Text("It's a Connection!")
                        .font(.system(size: 32, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                    
                    Text("Your consciousness frequencies are aligned")
                        .font(.system(size: 18, weight: .medium, design: .rounded))
                        .foregroundColor(.white.opacity(0.8))
                        .multilineTextAlignment(.center)
                }
                
                Button(action: onDismiss) {
                    Text("Start Chatting")
                        .font(.system(size: 18, weight: .semibold, design: .rounded))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(
                            RoundedRectangle(cornerRadius: 25)
                                .fill(
                                    LinearGradient(
                                        colors: [Color.pink, Color.purple],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                        )
                        .shadow(color: .pink.opacity(0.5), radius: 20, x: 0, y: 10)
                }
            }
            .padding(.horizontal, 40)
            .scaleEffect(showCelebration ? 1.0 : 0.8)
            .opacity(showCelebration ? 1.0 : 0.0)
        }
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8).delay(0.1)) {
                showCelebration = true
            }
        }
    }
}

// MARK: - Consciousness Background
struct ConsciousnessBackground: View {
    @State private var animateGradient = false
    
    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.04, green: 0.055, blue: 0.153), // Deep purple #0A0E27
                    Color(red: 0.067, green: 0.133, blue: 0.4),  // Electric blue
                    Color(red: 0.133, green: 0.067, blue: 0.533), // Consciousness purple
                    Color(red: 0.02, green: 0.02, blue: 0.067)    // Deep space
                ]),
                startPoint: animateGradient ? .topLeading : .bottomTrailing,
                endPoint: animateGradient ? .bottomTrailing : .topLeading
            )
            
            // Floating consciousness particles
            ForEach(0..<15, id: \.self) { index in
                Circle()
                    .fill(Color.cyan.opacity(0.1))
                    .frame(width: CGFloat.random(in: 2...6))
                    .position(
                        x: CGFloat.random(in: 0...400),
                        y: CGFloat.random(in: 0...800)
                    )
                    .animation(
                        .easeInOut(duration: Double.random(in: 4...8))
                        .repeatForever(autoreverses: true)
                        .delay(Double.random(in: 0...3)),
                        value: animateGradient
                    )
            }
        }
        .ignoresSafeArea()
        .onAppear {
            withAnimation(.easeInOut(duration: 8).repeatForever(autoreverses: true)) {
                animateGradient = true
            }
        }
    }
}

// Extension for corner radius
extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}

#Preview("Meet Me Dating App") {
    MeetMeDatingApp()
}
