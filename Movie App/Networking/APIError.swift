//
//  APIError.swift
//  Movie App
//
//  Created by Ujjwal Rajput on 30/08/25.
//

import Foundation

enum APIError: Error {
    case invalidURL
    case requestFailed
    case decodingFailed
}
