//
//  AppCoordinator.swift
//  ModularApproch
//
//  Created by karthik on 12/26/25.
//

import Plugin
import Container
import PLPFeature

final class AppCoordinator {

    private let container = Container()

    func start() {
        container.register(NetworkService.self) {
            DefaultNetworkService()
        }
//        App doesn’t know PLPCoordinator
//
//        Feature owns its creation logic
//
//        Dependencies injected cleanly
//
//        Easy to add/remove features
//
//        Scales to many modules
        container.register(PLPOutput.self) {
            self   // AppCoordinator
        }
        PLPBootstrap.register(container: container)
        
        
        let factory = container.resolve(CoordinatorFactory.self)
        factory.makeCoordinator().start()
    }
}

// Main App
final class DefaultNetworkService: NetworkService {
    func request() {
        // real API call here
    }
}


extension AppCoordinator: PLPOutput {
    func plpDidFinish() {
        
    }
}
