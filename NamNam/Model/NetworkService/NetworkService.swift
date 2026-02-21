import Foundation

final class NetworkService: NetworkServiceProtocol {
    private let baseURL = "https://www.themealdb.com/api/json/v1/1/"
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func request<T>(endpoint: MealEndPoint) async throws -> T where T: Decodable {
        
        guard var urlComponents = URLComponents(string: baseURL + endpoint.path) else {
            throw NetworkError.invalidURL
        }

        // ✅ Always assign queryItems, even if empty — don't conditionally nil it
        let items = endpoint.queryItems
        urlComponents.queryItems = items.isEmpty ? nil : items

        guard let url = urlComponents.url else {
            throw NetworkError.invalidURL
        }

        // ✅ Print the FINAL url after query items attached
        print("🌐 Requesting: \(url.absoluteString)")

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.timeoutInterval = 30 // ✅ Add timeout
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        do {
            let (data, response) = try await session.data(for: request)

            guard let httpResponse = response as? HTTPURLResponse else {
                throw NetworkError.noData
            }

            // ✅ Print status code to debug
            print("📡 Status: \(httpResponse.statusCode) for \(url.absoluteString)")

            guard (200...299).contains(httpResponse.statusCode) else {
                throw NetworkError.serverError(statusCode: httpResponse.statusCode)
            }

            // ✅ Print raw response to debug decoding issues
            if let raw = String(data: data, encoding: .utf8) {
                print("📦 Response: \(raw.prefix(200))")
            }

            do {
                let decoder = JSONDecoder()
                return try decoder.decode(T.self, from: data)
            } catch {
                print("❌ Decoding error: \(error)")
                throw NetworkError.decodingError(error)
            }

        } catch let error as NetworkError {
            throw error
        } catch {
            print("❌ Network error: \(error)")
            throw NetworkError.unknown(error)
        }
    }
}
