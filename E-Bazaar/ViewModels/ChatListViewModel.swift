//
//  ChatListViewModel.swift
//  E-Bazaar
//
//  Created by Jaloliddin Esonboyev on 28/12/2026.
//

import SwiftUI

@MainActor
final class ChatListViewModel: ObservableObject {

    @Published var searchText = ""
    @Published private(set) var conversations: [ChatConversation] = [
        ChatConversation(
            storeName: "Terra Pro",
            storeAvatar: "bag.fill",
            lastMessage: "Excepteur sint occaecat cupidatat...",
            timeString: "10:49 AM",
            unreadCount: 2,
            messages: []
        ),
        ChatConversation(
            storeName: "Joybox",
            storeAvatar: "gift.fill",
            lastMessage: "Ut enim ad minima veniam, quis no...",
            timeString: "10:49 AM",
            isReadByRecipient: true
        ),
        ChatConversation(
            storeName: "Media Market",
            storeAvatar: "laptopcomputer",
            lastMessage: "Neque porro quisquam est, qui dolo...",
            timeString: "10:49 AM",
            isReadByRecipient: true
        ),
        ChatConversation(
            storeName: "Ali Express",
            storeAvatar: "a.circle.fill",
            lastMessage: "Alright, looking forward to it!",
            timeString: "10:49 AM",
            isReadByRecipient: true,
            messages: [
                ChatMessage(senderName: "Ali Express", text: "", isFromUser: false, timestamp: "Friday 2:20pm", attachmentName: "Latest screenshot.jpg", attachmentSize: "1.2 MB"),
                ChatMessage(senderName: "Me", text: "Confirmed!", isFromUser: true, timestamp: "Friday 2:20pm"),
                ChatMessage(senderName: "Me", text: "When can you resolve the issue?", isFromUser: true, timestamp: "Friday 2:20pm"),
                ChatMessage(senderName: "Ali Express", text: "I'm sorry man, I'll let you know today", isFromUser: false, timestamp: "Friday 2:20pm"),
                ChatMessage(senderName: "Me", text: "Alright, looking forward to it!", isFromUser: true, timestamp: "Friday 2:20pm")
            ]
        ),
        ChatConversation(
            storeName: "Allegro",
            storeAvatar: "cart.fill",
            lastMessage: "Lorem ipsum dolor sit amet, consec...",
            timeString: "10:49 AM",
            isReadByRecipient: true
        )
    ]

    var filteredConversations: [ChatConversation] {
        guard !searchText.isEmpty else { return conversations }
        return conversations.filter {
            $0.storeName.localizedCaseInsensitiveContains(searchText)
        }
    }

    func deleteConversation(_ conversation: ChatConversation) {
        conversations.removeAll { $0.id == conversation.id }
    }

    func toggleMute(_ conversation: ChatConversation) {
        guard let index = conversations.firstIndex(where: { $0.id == conversation.id }) else { return }
        conversations[index].isMuted.toggle()
    }

    func syncMessages(for conversationID: String, messages: [ChatMessage]) {
        guard let index = conversations.firstIndex(where: { $0.id == conversationID }) else { return }
        conversations[index].messages = messages
        if let latest = messages.last {
            conversations[index].lastMessage = latest.text.isEmpty ? (latest.attachmentName ?? "Attachment") : latest.text
            conversations[index].timeString = latest.timestamp
            conversations[index].unreadCount = 0
        }
    }
}

@MainActor
final class ChatDetailViewModel: ObservableObject {

    let conversation: ChatConversation

    @Published private(set) var messages: [ChatMessage]
    @Published var newMessageText = ""

    private let onMessagesUpdated: (([ChatMessage]) -> Void)?

    init(
        conversation: ChatConversation,
        onMessagesUpdated: (([ChatMessage]) -> Void)? = nil
    ) {
        self.conversation = conversation
        self.messages = conversation.messages
        self.onMessagesUpdated = onMessagesUpdated
    }

    var canSend: Bool {
        !newMessageText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    func sendMessage() {
        let text = newMessageText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { return }

        let newMsg = ChatMessage(
            senderName: "Me",
            text: text,
            isFromUser: true,
            timestamp: "Just now"
        )
        messages.append(newMsg)
        newMessageText = ""
        onMessagesUpdated?(messages)
    }
}
