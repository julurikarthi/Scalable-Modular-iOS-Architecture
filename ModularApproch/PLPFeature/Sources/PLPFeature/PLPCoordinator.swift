//
//  PLPCoordinator.swift
//  PLPFeature
//
//  Created by karthik on 12/26/25.
//

import Plugin
import Container

final class PLPCoordinator: Coordinator {
    private let output: PLPOutput
    init(output: PLPOutput) {
           self.output = output
       }
    
    func start() {
        print("PLP started")
    }
}

final class PLPFactory: CoordinatorFactory {

    private let container: Container

    init(container: Container) {
        self.container = container
    }

    func makeCoordinator() -> Coordinator {
        let output = container.resolve(PLPOutput.self)
        return PLPCoordinator(output: output)
    }
}

extension PLPFactory: PLPCoordinatorFactory {
    func makeMain() -> any Coordinator {
        PLPMainCoordinator()
    }
    
    func makeFilters() -> any Coordinator {
        PLPFilterCoordinator()
    }
}


public enum PLPBootstrap {
    public static func register(container: Container) {
        container.register(CoordinatorFactory.self) {
            PLPFactory(container: container)
        }
    }
}

final class PLPMainCoordinator: Coordinator {
    func start() { print("PLP Main") }
}

final class PLPFilterCoordinator: Coordinator {
    func start() { print("PLP Filters") }
}
