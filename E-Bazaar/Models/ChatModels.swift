//
//  ChatModels.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 28/12/2026.
//

import Foundation

struct ChatConversation: Identifiable, Hashable, Codable {
    var id: String { storeName }
    let storeName: String
    let storeAvatar: String
    var lastMessage: String
    var timeString: String
    var unreadCount: Int = 0
    var isReadByRecipient: Bool = false
    var isMuted: Bool = false
    var messages: [ChatMessage] = []
}

struct ChatMessage: Identifiable, Hashable, Codable {
    var id = UUID()
    let senderName: String
    let text: String
    let isFromUser: Bool
    let timestamp: String
    var attachmentName: String? = nil
    var attachmentSize: String? = nil
}
