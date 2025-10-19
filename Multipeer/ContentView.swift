//
//  ContentView.swift
//  Multipeer
//
//  Created by Aleksandr Zhazhoyan on 19.10.2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var multipeer = MultipeerService()
    @State private var messageToSend = ""
    
    var body: some View {
        NavigationView {
            VStack(spacing: 16) {
                Text("Connected peers: \(multipeer.connectedPeers.count)")
                    .font(.headline)
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 6) {
                        ForEach(multipeer.receivedMessages, id: \.self) { msg in
                            Text(msg)
                                .padding(8)
                                .background(Color.gray.opacity(0.2))
                                .cornerRadius(8)
                        }
                    }
                }
                .frame(maxHeight: 300)
                .padding(.horizontal)
                
                HStack {
                    TextField("Enter message...", text: $messageToSend)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    
                    Button("Send") {
                        multipeer.send(messageToSend)
                        messageToSend = ""
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(messageToSend.isEmpty)
                }
                .padding()
            }
            .navigationTitle("Local Chat")
        }
    }
}

#Preview {
    ContentView()
}
