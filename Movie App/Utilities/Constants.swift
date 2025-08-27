//
//  Constants.swift
//  Movie App
//
//  Created by Ujjwal Rajput on 27/08/25.
//

import Foundation
import UIKit

struct APIConstants {
    static let baseURL = "https://api.themoviedb.org/3"
    static let imageBaseURL = "https://image.tmdb.org/t/p"
    static let apiKey = "60176c8447c3e5dc28465329b53f6de9"
    
    
    static let posterSizeSmall = "/w154"
    static let posterSizeMedium = "/w342"
    static let posterSizeLarge = "/w500"
    static let backdropSize = "/w780"
}

struct AppConstants {
    static let appName = "Movie App"
    
    struct UserDefaults {
        static let isUserLoggedIn = "isUserLoggedIn"
        static let userEmail = "userEmail"
        static let enableBiometrics = "enableBiometrics"
        static let rememberMe = "rememberMe"
    }
    
    struct Keychain {
        static let userPassword = "userPassword"
        static let service = "MovieDiscoveryApp"
    }
    
    struct Coredata {
        static let containerName = "MovieDiscoveryApp"
        static let favoriteMovieEntity = "FavoriteMovie"
        static let userEntity = "User"
    }
}

struct DesignConstants {
    
    // Colors
    struct Colors {
        static let primary = UIColor.systemBlue
        static let secondary = UIColor.systemIndigo
        static let background = UIColor.systemBackground
        static let secondaryBackground = UIColor.secondarySystemBackground
        static let accent = UIColor.systemOrange
        static let error = UIColor.systemRed
        static let success = UIColor.systemGreen
        
        // Custom colors for dark/light mode
        static let cardBackground = UIColor { traitCollection in
            return traitCollection.userInterfaceStyle == .dark ?
                UIColor(red: 0.11, green: 0.11, blue: 0.12, alpha: 1) :
                UIColor.white
        }
    }
    
    // Spacing
    struct Spacing {
        static let small: CGFloat = 8
        static let medium: CGFloat = 16
        static let large: CGFloat = 24
        static let extraLarge: CGFloat = 32
    }
    
    // Font Sizes
    struct FontSize {
        static let caption: CGFloat = 12
        static let body: CGFloat = 16
        static let heading: CGFloat = 20
        static let title: CGFloat = 24
        static let largeTitle: CGFloat = 32
    }
    
    // Corner Radius
    struct CornerRadius {
        static let small: CGFloat = 4
        static let medium: CGFloat = 8
        static let large: CGFloat = 12
        static let extraLarge: CGFloat = 16
    }
    
    // Layout
    struct Layout {
        static let movieCellWidth: CGFloat = 120
        static let movieCellHeight: CGFloat = 180
        static let sectionHeaderHeight: CGFloat = 50
    }
}

// MARK: - Animation Constants
struct AnimationConstants {
    static let defaultDuration: TimeInterval = 0.3
    static let fastDuration: TimeInterval = 0.2
    static let slowDuration: TimeInterval = 0.5
    static let springDamping: CGFloat = 0.8
    static let springVelocity: CGFloat = 0.5
}

struct ErrorMessages {
    static let networkError = "Network connection failed. Please check your internet connection."
    static let authenticationFailed = "Invalid email or password. Please try again."
    static let dataLoadError = "Failed to load data. Please try again."
    static let noDataFound = "No data found."
    static let somethingWentWrong = "Something went wrong. Please try again."
}

struct ScreenIdentifiers {
    static let welcome = "WelcomeScreen"
    static let login = "LoginScreen"
    static let signup = "SignupScreen"
    static let home = "HomeScreen"
    static let search = "SearchScreen"
    static let favorites = "FavoritesScreen"
    static let profile = "ProfileScreen"
    static let movieDetail = "MovieDetailScreen"
}

