//
//  PLPCoordinator.swift
//  Plugin
//
//  Created by karthik on 12/26/25.
//

public protocol Coordinator {
    func start()
}

public protocol CoordinatorFactory {
    func makeCoordinator() -> Coordinator
}
public protocol PLPCoordinatorFactory {
    func makeMain() -> Coordinator
    func makeFilters() -> Coordinator
}
