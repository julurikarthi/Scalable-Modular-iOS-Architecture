// The Swift Programming Language
// https://docs.swift.org/swift-book
public final class Container {
    private var factories: [String: () -> Any] = [:]

    public init() {}

    public func register<T>(_ type: T.Type, factory: @escaping () -> T) {
        factories[String(describing: type)] = factory
    }

    public func resolve<T>(_ type: T.Type) -> T {
        factories[String(describing: type)]!() as! T
    }
}
