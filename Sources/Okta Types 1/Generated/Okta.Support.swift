public import JSON

extension Okta {
    public static let origins: [String] = ["https://drapp.yourOktaDomain.okta.com", "https://drapp.yourOrgSubDomain.okta.com"]
}

extension Okta {
    public static func has(_ json: JSON, _ keys: [String]) -> Bool {
        let present = Swift.Set((json.object ?? []).map(\.key))
        return keys.allSatisfy(present.contains)
    }
}

extension Okta {
    public struct Alternatives<Output>: Sendable {
        let read: @Sendable (JSON) throws(JSON.Error) -> Output
        let write: @Sendable (Output) throws(JSON.Error) -> JSON

        public init(
            read: @escaping @Sendable (JSON) throws(JSON.Error) -> Output,
            write: @escaping @Sendable (Output) throws(JSON.Error) -> JSON
        ) {
            self.read = read
            self.write = write
        }
    }
}

extension Okta.Alternatives: JSON.Coding {
    public typealias Input = JSON.Span.Stream
    public typealias Buffer = [UInt8]
    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Output { try read(try JSON.coder.parse(&input)) }

    public func serialize(_ output: borrowing Output, into buffer: inout [UInt8]) throws(JSON.Error) {
        JSON.Encode.encode(try write(copy output).value, into: &buffer)
    }
}

extension Okta {
    // TRACKING: rule-codes/toolchain-issues#148. Swift 6.4.x crashes on a generic enum with an indirect case in a consumed input.
    public struct Indirect<Value: Hashable & Sendable & JSON.Coded>: Hashable, Sendable, JSON.Coded {
        private var storage: [Value]

        public init(_ value: Value) { storage = [value] }
    }
}

extension Okta.Indirect {
    public var value: Value {
        get { storage[0] }
        set { storage[0] = newValue }
    }
}

extension Okta.Indirect {
    public struct Codec: JSON.Coding, Hashable, Sendable {
        public init() {}
    }

    public static var coder: Codec { Codec() }
}

extension Okta.Indirect.Codec {
    public typealias Input = JSON.Span.Stream
    public typealias Output = Okta.Indirect<Value>
    public typealias Buffer = [UInt8]
    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Okta.Indirect<Value> { .init(try Value.coder.parse(&input)) }

    public func serialize(_ output: borrowing Okta.Indirect<Value>, into buffer: inout [UInt8]) throws(JSON.Error) {
        try Value.coder.serialize(output.value, into: &buffer)
    }
}
