//
//  NetworkServiceProtocol.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 28/12/2025.
//
import Foundation

protocol NetworkServiceProtocol{
    func request<T: Decodable>(endpoint: MealEndPoint) async throws -> T
}
