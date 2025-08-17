//
//  SandwichDetail.swift
//  Sandwiches
//
//  Created by Carmine on 8/16/25.
//

import SwiftUI

struct SandwichDetail: View {
    var sandwich: Sandwich
    
    @State private var zoomed: Bool = false
    var body: some View {
        VStack {
            
        Spacer(minLength: 0)
            Image(sandwich.imageName)
                .resizable()
                .aspectRatio(contentMode: zoomed ? .fill : .fit)
                .onTapGesture {
                    withAnimation {
                        zoomed.toggle()
                    }
                }
            Spacer(minLength: 0)
            
            if(sandwich.isSpicy && !zoomed){
                HStack {
                    Spacer()
                    Label("Spicy", systemImage: "flame.fill")
                    Spacer()
                }
                .padding(/*@START_MENU_TOKEN@*/.all/*@END_MENU_TOKEN@*/)
                .font(.headline.smallCaps())
                .background(Color.red)
                .foregroundColor(.yellow)
                .transition(.move(edge: .bottom))
            }
        }
        .navigationTitle(sandwich.name)
        .edgesIgnoringSafeArea(.bottom)
        
    }
}

#Preview {
    
    Group {
        NavigationView {
            SandwichDetail(sandwich: testData[8])
        }
    }
}
