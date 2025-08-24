//
//  ContentView.swift
//  ThoughtOfTheDayWatchApp Watch App
//
//  Created by Anto Justus on 08/08/25.
//
import SwiftUI

struct ContentView: View {
    @State private var currentQuote: Quote = QuoteService.fallbackQuotes[0]
    @State private var allQuotes: [Quote] = []
    @State private var hasLoaded = false

    var body: some View {
        VStack(spacing: 10) {
            Text("“\(currentQuote.quote)”")
                .multilineTextAlignment(.center)
                .lineLimit(nil) // Allows unlimited lines
                .fixedSize(horizontal: false, vertical: true) // Prevents truncation
                .padding()

            Text("- \(currentQuote.author)")
                .font(.footnote)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .lineLimit(nil)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.horizontal)

            Button("Show Next") {
                showRandomQuote()
            }
        }
        .padding()
        .onAppear {
            if !hasLoaded {
                QuoteService.fetchQuotes { quotes in
                    self.allQuotes = quotes
                    self.showRandomQuote()
                    self.hasLoaded = true
                }
            }
        }
    }

    func showRandomQuote() {
        if allQuotes.isEmpty {
            currentQuote = QuoteService.fallbackQuotes.randomElement()!
        } else {
            currentQuote = allQuotes.randomElement()!
        }
    }
}
