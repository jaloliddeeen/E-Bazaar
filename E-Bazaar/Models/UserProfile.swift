//
//  UserProfile.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 27/12/2026.
//

import Foundation

struct UserProfile: Equatable, Codable {
    var name: String
    var surname: String
    var phoneNumber: String
    var email: String

    var fullName: String {
        "\(name) \(surname)".trimmingCharacters(in: .whitespaces)
    }

    var initials: String {
        let first = name.first.map(String.init) ?? ""
        let last = surname.first.map(String.init) ?? ""
        return (first + last).uppercased()
    }
}
