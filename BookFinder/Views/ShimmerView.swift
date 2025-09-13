//
//  ShimmerView.swift
//  BookFinder
//
//  Created by MaheshGubbi on 10/09/25.
//

import SwiftUI

struct ShimmerView: View {
    @State private var isAnimating = false
    
    var body: some View {
        RoundedRectangle(cornerRadius: 8)
            .fill(
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color.gray.opacity(0.3),
                        Color.gray.opacity(0.5),
                        Color.gray.opacity(0.3)
                    ]),
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .overlay(
                GeometryReader { geometry in
                    RoundedRectangle(cornerRadius: 8)
                        .fill(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    Color.clear,
                                    Color.white.opacity(0.5),
                                    Color.clear
                                ]),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: geometry.size.width * 2)
                        .offset(x: isAnimating ? geometry.size.width : -geometry.size.width)
                }
                .mask(
                    RoundedRectangle(cornerRadius: 8)
                )
            )
            .onAppear {
                withAnimation(Animation.linear(duration: 1.5).repeatForever(autoreverses: false)) {
                    isAnimating.toggle()
                }
            }
    }
}

struct ShimmerRowView: View {
    var body: some View {
        HStack {
            ShimmerView()
                .frame(width: 60, height: 80)
                .padding(.horizontal, 20) 
            
            VStack(alignment: .leading, spacing: 8) {
                ShimmerView()
                    .frame(height: 16)
                
                ShimmerView()
                    .frame(height: 14)
                    .frame(width: 150)
                
                ShimmerView()
                    .frame(height: 14)
                    .frame(width: 100)
            }
        }
        .padding(.vertical, 8)
    }
}

struct ShimmerView_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            ShimmerRowView()
            ShimmerRowView()
            ShimmerRowView()
        }
        .padding()
    }
}
