//
//  ContentView.swift
//  TiFapp1
//
//  Created by Florin on 10/18/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack {Color(.black)
                .ignoresSafeArea()
            VStack {
                
                Image("ImagineTort")
                    .resizable()
                    .cornerRadius(15)
                    .aspectRatio(contentMode: .fit)
                    .padding(/*@START_MENU_TOKEN@*/.all/*@END_MENU_TOKEN@*/)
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
