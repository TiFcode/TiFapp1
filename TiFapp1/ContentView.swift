//
//  ContentView.swift
//  TiFapp1
//
//  Created by Florin on 10/18/25.
//

import SwiftUI

struct ContentView: View {
    // State variables for transformations
    @State private var scale: CGFloat = 1.0
    @State private var lastScale: CGFloat = 1.0
    
    @State private var rotation: Angle = .zero
    @State private var lastRotation: Angle = .zero
    
    @State private var offset: CGSize = .zero
    @State private var lastOffset: CGSize = .zero
    
    var body: some View {
        ZStack {Color(.black)
                .ignoresSafeArea()
            VStack {
                
                Image("ImagineTort")
                    .resizable()
                    .cornerRadius(15)
                    .aspectRatio(contentMode: .fit)
                    .padding(/*@START_MENU_TOKEN@*/.all/*@END_MENU_TOKEN@*/)
                    // Apply transformations
                    .scaleEffect(scale)
                    .rotationEffect(rotation)
                    .offset(offset)
                    // Add gestures
                    .gesture(
                        // Magnification gesture for zoom
                        MagnificationGesture()
                            .onChanged { value in
                                scale = lastScale * value
                            }
                            .onEnded { value in
                                lastScale = scale
                            }
                    )
                    .simultaneousGesture(
                        // Rotation gesture
                        RotationGesture()
                            .onChanged { value in
                                rotation = lastRotation + value
                            }
                            .onEnded { value in
                                lastRotation = rotation
                            }
                    )
                    .simultaneousGesture(
                        // Drag gesture for panning
                        DragGesture()
                            .onChanged { value in
                                offset = CGSize(
                                    width: lastOffset.width + value.translation.width,
                                    height: lastOffset.height + value.translation.height
                                )
                            }
                            .onEnded { value in
                                lastOffset = offset
                            }
                    )
                
                Text("Tort Mousse cu Visine")
                    .font(/*@START_MENU_TOKEN@*/.largeTitle/*@END_MENU_TOKEN@*/)
                    .fontWeight(.semibold)
                    .foregroundColor(Color.white)
            }
        }
        
        

    }
}

#Preview {
    ContentView()
}
