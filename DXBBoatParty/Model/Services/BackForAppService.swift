//
//  BackForAppDataBase.swift
//  DXBBoatParty
//
//  Created by Mohamed Atallah on 09/11/2025.
//

import Foundation
import ParseSwift

final class BackForAppService {

    // MARK: - 1. Initialize Parse SDK
    static func initialize() {
        ParseSwift.initialize(applicationId: BackForAppConstants.applicationId,
                              clientKey: BackForAppConstants.clientKey,
                              serverURL: BackForAppConstants.serverURL)
        print("✅ Parse initialized")
    }

    // MARK: - 2. Fetch the DXB Boat Party event
    static func fetchDXBBoatParty() async throws -> (event: Event?, imageData: Data?) {
        let query = Event.query("title" == "DXB Boat Party")
        let event = try await query.first()
        print("✅ Event fetched:", event.title ?? "unknown")
        guard let url = event.coverImage?.url else { return (event, nil)}
        let imageData = try await FetchCoverImageService.fetchCoverImage(for: url)
        return (event, imageData)
    }

}


