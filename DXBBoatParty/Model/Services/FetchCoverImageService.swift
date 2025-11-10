//
//  FetchCoverImageService.swift
//  DXBBoatParty
//
//  Created by Mohamed Atallah on 10/11/2025.
//

import Foundation

final class FetchCoverImageService {
    // MARK: - 3. Fetch cover image Data
    static func fetchCoverImage(for url: URL) async throws -> Data {
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            return data
        } catch {
           print("⚠️ No cover image found")
            throw error
        }
    }
}
