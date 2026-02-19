//
//  NetworkService.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 28/12/2025.
//
import Foundation
final class NetworkService: NetworkServiceProtocol{
    private let baseURL = "https://www.themealdb.com/api/json/v1/1/"
    private let session: URLSession
    
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    func request<T>(endpoint: MealEndPoint) async throws -> T where T : Decodable {
        guard var urlComponents = URLComponents(string: baseURL + endpoint.path) else {
                  throw NetworkError.invalidURL
              }
              
              urlComponents.queryItems = endpoint.queryItems.isEmpty ? nil : endpoint.queryItems
              
              guard let url = urlComponents.url else {
                  throw NetworkError.invalidURL
              }
              
              var request = URLRequest(url: url)
              request.httpMethod = "GET"
              request.setValue("application/json", forHTTPHeaderField: "Accept")
              
              do {
                  let (data, response) = try await session.data(for: request)
                  
                  guard let httpResponse = response as? HTTPURLResponse else {
                      throw NetworkError.noData
                  }
                  
                  guard (200...299).contains(httpResponse.statusCode) else {
                      throw NetworkError.serverError(statusCode: httpResponse.statusCode)
                  }
                  
                  do {
                      let decoder = JSONDecoder()
                      let decodedData = try decoder.decode(T.self, from: data)
                      return decodedData
                  } catch {
                      throw NetworkError.decodingError(error)
                  }
                  
              } catch let error as NetworkError {
                  throw error
              } catch {
                  throw NetworkError.unknown(error)
              }
          }
}
