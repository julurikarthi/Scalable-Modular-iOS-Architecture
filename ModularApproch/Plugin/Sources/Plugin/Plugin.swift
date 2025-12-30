// The Swift Programming Language
// https://docs.swift.org/swift-book

// Plugin
public protocol NetworkService {
    func request()
}

public protocol PLPOutput {
    func plpDidFinish()
}
