//
//  Repository.swift
//  Caxosca
//
//  Created by Herve Crespel on 16/12/2026.
//

import Foundation
import Combine

@MainActor
final class Repository: ObservableObject {
    private let api: ClientProtocol

    init(api: ClientProtocol) {
        self.api = api
    }

    func fetch() async throws -> String? {
        let action = ActionAcces(key:"products", type:"J"  )
        return try await api.traiter(action.data, action.code)
    }
}



