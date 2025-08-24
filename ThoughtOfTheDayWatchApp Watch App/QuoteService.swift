import Foundation

class QuoteService {
    // Fallback quotes
    static let fallbackQuotes: [Quote] = [
        Quote(quote: "Stay hungry, stay foolish.", author: "Steve Jobs"),
        Quote(quote: "Success is not in what you have, but who you are.", author: "Bo Bennett"),
        Quote(quote: "Believe you can and you're halfway there.", author: "Theodore Roosevelt")
    ]
    
    // API Endpoint (Replace with your own mocky.io link)
    static let quoteURL = URL(string: "https://justus-solutions.in/message.json")!

    static func fetchQuotes(completion: @escaping ([Quote]) -> Void) {
        let request = URLRequest(url: quoteURL, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: 10)

        URLSession.shared.dataTask(with: request) { data, response, error in
            guard let data = data,
                  let quotes = try? JSONDecoder().decode([Quote].self, from: data)
            else {
                // Use fallback if API fails
                DispatchQueue.main.async {
                    completion(fallbackQuotes)
                }
                return
            }

            DispatchQueue.main.async {
                completion(quotes)
            }
        }.resume()
    }
}
