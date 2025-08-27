//
//  APIEndpoint.swift
//  Movie App
//
//  Created by Ujjwal Rajput on 30/08/25.
//

import Foundation

enum APIEndpoint {
    static let baseURL = "https://api.themoviedb.org/3"
    static let apiKey = APIConstants.apiKey

    case popularMovies
    case recommendedMovies(movieID: Int)

    var url: URL? {
        switch self {
        case .popularMovies:
            return URL(string: "\(Self.baseURL)/movie/popular?api_key=\(Self.apiKey)")
        case .recommendedMovies(let movieID):
            return URL(string: "\(Self.baseURL)/movie/\(movieID)/recommendations?api_key=\(Self.apiKey)")
        }
    }
}
