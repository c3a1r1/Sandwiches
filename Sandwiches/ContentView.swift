//
//  ContentView.swift
//  Sandwiches
//
//  Created by Carmine on 8/15/25.
//

import SwiftUI

struct ContentView: View {
    @ObservedObject var store: SandwichStore
    
    
    var body: some View {
        NavigationView {
            List {
                ForEach(store.sandwiches){sandwich in
                    SandwichCell(sandwich: sandwich)
                }
                .onMove(perform: moveSandwich)
                .onDelete(perform: deleteSandwiches)
                HStack {
                    Spacer()
                    Text("\(store.sandwiches.count) Sandwiches")
                        .foregroundColor(.secondary)
                    Spacer()
                }
                
            }
            .navigationTitle("Sandwiches")
            .toolbar{
                EditButton()
            }
            
            Text("Select a sandwich")
                .font(.largeTitle)
        }
    }
    
    func makeSandwich(){
        withAnimation{
            store.sandwiches.append(Sandwich(name: "PattyMelt", ingredientCount: 3, isSpicy: false))
        }
    }
    
    func moveSandwich(from source: IndexSet, to destination: Int) {
        withAnimation {
            store.sandwiches.move(fromOffsets: source, toOffset: destination)
        }
    }
    
    func deleteSandwiches(at offsets: IndexSet) {
        withAnimation {
            store.sandwiches.remove(atOffsets: offsets)
        }
    }
}

#Preview {
    ContentView(store: testStore)
}

struct SandwichCell: View {
    var sandwich: Sandwich
    
    var body: some View {
        NavigationLink(destination: SandwichDetail(sandwich: sandwich)) {
            HStack{
                Image(sandwich.thumbnailName)
                    .cornerRadius(8)
                VStack(alignment: .leading) {
                    Text(sandwich.name)
                    Text("\(sandwich.ingredientCount) ingredients")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
        }
    }
}
