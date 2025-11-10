//
//  DXBBoatPartyPresenter.swift
//  DXBBoatParty
//
//  Created by Mohamed Atallah on 10/11/2025.
//

import Foundation

protocol BasePresenter: AnyObject {
    func loadEvent() async
}

final class DXBBoatPartyPresenter: BasePresenter {
    
    // MARK: - Properties
    weak var view: BaseView!
    
    // MARK: - Methods
    func loadEvent() async {
        do {
            view.startLoading()
            let (event, imageData) = try await BackForAppService.fetchDXBBoatParty()
            guard let event else { return }
            await MainActor.run {
                view.updateUI(with: event)
            }
            guard let imageData else { return }
              
                    await MainActor.run {
                        view.updateImage(with: imageData)
                    }
                
            
            view.stopLoading()
        } catch {
            print("❌ Failed to load event:", error)
        }
    }
    
    private func fetchCoverImage(from: URL) {
        
    }
}
