//
//  NetworkError.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 28/12/2025.
//
import Foundation

enum NetworkError: LocalizedError {
    case invalidURL
    case noData
    case decodingError(Error)
    case serverError(statusCode: Int)
    case unknown(Error)
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .noData:
            return "No data received from server"
        case .decodingError(let error):
            return "Failed to decode data: \(error.localizedDescription)"
        case .serverError(let code):
            return "Server error (code: \(code))"
        case .unknown(let error):
            return "An error occurred: \(error.localizedDescription)"
        }
    }
}
