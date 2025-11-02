//
//  ContentView.swift
//  TiFapp1
//
//  Created by Florin on 10/18/25.
//

import SwiftUI
import UIKit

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
                
                ZStack {
                    // Base image without transformations for gesture area
                    Image("ImagineTort")
                        .resizable()
                        .cornerRadius(15)
                        .aspectRatio(contentMode: .fit)
                        .padding(/*@START_MENU_TOKEN@*/.all/*@END_MENU_TOKEN@*/)
                        .opacity(0.01) // Nearly invisible but still receives touches
                        .overlay(
                            GestureHandlerView(
                                onPinch: { newScale in
                                    scale = lastScale * newScale
                                },
                                onPinchEnd: {
                                    lastScale = scale
                                },
                                onRotate: { newRotation in
                                    rotation = lastRotation + Angle(radians: newRotation)
                                },
                                onRotateEnd: {
                                    lastRotation = rotation
                                },
                                onPan: { translation in
                                    offset = CGSize(
                                        width: lastOffset.width + translation.width,
                                        height: lastOffset.height + translation.height
                                    )
                                },
                                onPanEnd: {
                                    lastOffset = offset
                                }
                            )
                        )
                    
                    // Visible transformed image
                    Image("ImagineTort")
                        .resizable()
                        .cornerRadius(15)
                        .aspectRatio(contentMode: .fit)
                        .padding(/*@START_MENU_TOKEN@*/.all/*@END_MENU_TOKEN@*/)
                        .scaleEffect(scale)
                        .rotationEffect(rotation)
                        .offset(offset)
                        .allowsHitTesting(false) // Don't interfere with gesture handling
                }
                
                Text("Tort Mousse cu Visine")
                    .font(/*@START_MENU_TOKEN@*/.largeTitle/*@END_MENU_TOKEN@*/)
                    .fontWeight(.semibold)
                    .foregroundColor(Color.white)
            }
        }
        
        

    }
}

// Custom gesture handler using UIKit for proper multi-finger support
struct GestureHandlerView: UIViewRepresentable {
    let onPinch: (CGFloat) -> Void
    let onPinchEnd: () -> Void
    let onRotate: (CGFloat) -> Void
    let onRotateEnd: () -> Void
    let onPan: (CGSize) -> Void
    let onPanEnd: () -> Void
    
    func makeUIView(context: Context) -> UIView {
        let view = UIView()
        view.isUserInteractionEnabled = true
        view.backgroundColor = UIColor.clear
        
        // Create gesture recognizers
        let pinchGesture = UIPinchGestureRecognizer(target: context.coordinator, action: #selector(context.coordinator.handlePinch(_:)))
        let rotateGesture = UIRotationGestureRecognizer(target: context.coordinator, action: #selector(context.coordinator.handleRotate(_:)))
        let panGesture = UIPanGestureRecognizer(target: context.coordinator, action: #selector(context.coordinator.handlePan(_:)))
        
        // Set delegates
        pinchGesture.delegate = context.coordinator
        rotateGesture.delegate = context.coordinator
        panGesture.delegate = context.coordinator
        
        // Add gestures to view
        view.addGestureRecognizer(pinchGesture)
        view.addGestureRecognizer(rotateGesture)
        view.addGestureRecognizer(panGesture)
        
        return view
    }
    
    func updateUIView(_ uiView: UIView, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, UIGestureRecognizerDelegate {
        var parent: GestureHandlerView
        
        init(_ parent: GestureHandlerView) {
            self.parent = parent
        }
        
        @objc func handlePinch(_ gesture: UIPinchGestureRecognizer) {
            if gesture.state == .changed {
                parent.onPinch(gesture.scale)
            } else if gesture.state == .ended || gesture.state == .cancelled {
                parent.onPinchEnd()
            }
        }
        
        @objc func handleRotate(_ gesture: UIRotationGestureRecognizer) {
            if gesture.state == .changed {
                parent.onRotate(gesture.rotation)
            } else if gesture.state == .ended || gesture.state == .cancelled {
                parent.onRotateEnd()
            }
        }
        
        @objc func handlePan(_ gesture: UIPanGestureRecognizer) {
            if gesture.state == .changed {
                let translation = gesture.translation(in: gesture.view)
                parent.onPan(CGSize(width: translation.x, height: translation.y))
            } else if gesture.state == .ended || gesture.state == .cancelled {
                parent.onPanEnd()
            }
        }
        
        // Allow simultaneous gesture recognition
        func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldRecognizeSimultaneouslyWith otherGestureRecognizer: UIGestureRecognizer) -> Bool {
            return true
        }
    }
}

#Preview {
    ContentView()
}
