//
//  ContentView.swift
//  ButtenChallenge
//
//  Created by Jacobson, Machiah - Student on 9/16/25.
//

import SwiftUI

struct ContentView: View {
    @State var everything = 0
    @State var counter1 = 0
    @State var counter2 = 0
    @State var counter3 = 0
    @State var newName = ""
    
    
    var body: some View {
        TextField("Enter name", text: $newName)
            .textFieldStyle(.roundedBorder)
            .font(.headline)
            .padding()
        Text(newName)
        
        Text("\(everything)")
            .font(.system(size: 200, weight: .bold, design: .rounded))
        
        
        
            HStack{
                Button {
                    counter1 += 1
                    everything += 1
                } label: {
                    Circle()
                        .frame(width: 110, height: 110)
                        .foregroundStyle(.blue)
                        .overlay {
                            Text("\(counter1)")
                                .font(.system(size: 50, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                        }
                }
                            Button {
                                counter2 += 1
                                everything += 2
                            } label: {
                                Circle()
                                    .frame(width: 110, height: 110)
                                    .foregroundStyle(.green)
                                    .overlay {
                                        Text("\(counter2)")
                                            .font(.system(size: 50, weight: .bold, design: .rounded))
                                            .foregroundColor(.white)
                              
                }
            }
                Button {
                    counter3 += 1
                    everything += 3
                } label: {
                    Circle()
                        .frame(width: 110, height: 110)
                        .foregroundStyle(.red)
                        .overlay {
                            Text("\(counter3)")
                                .font(.system(size: 50, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                            
                        }
                }
        }

        .padding()
    }
}

#Preview {
    ContentView()
}
