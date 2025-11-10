//
//  SceneDelegate.swift
//  DXBBoatParty
//
//  Created by Mohamed Atallah on 09/11/2025.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?


    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        
        guard let windowScene = (scene as? UIWindowScene) else { return }
        window = UIWindow(windowScene: windowScene)
        
        BackForAppService.initialize()
        
        let presenter = DXBBoatPartyPresenter()
        let vc = DXBBoatPartyViewController(presenter: presenter)
        presenter.view = vc
        window?.rootViewController = vc
        window?.makeKeyAndVisible()
    }

}

