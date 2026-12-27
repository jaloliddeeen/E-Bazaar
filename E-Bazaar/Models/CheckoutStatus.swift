//
//  CheckoutStatus.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 27/12/2026.
//

import Foundation

enum CheckoutStatus: Identifiable, Equatable, Codable {
    case awaiting
    case success(estimatedDelivery: String)
    case error(message: String, code: String)
    
    var id: String {
        switch self {
        case .awaiting:
            return "awaiting"
        case .success:
            return "success"
        case .error:
            return "error"
        }
    }
}
