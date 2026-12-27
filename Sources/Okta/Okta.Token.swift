public import Okta_Types_1

extension Okta {
    @frozen public struct Token: RawRepresentable, Hashable, Sendable {
        public let rawValue: Swift.String

        public init(rawValue: Swift.String) {
            self.rawValue = rawValue
        }
    }
}

extension Okta.Token: ExpressibleByStringLiteral {
    public init(stringLiteral value: Swift.String) {
        self.init(rawValue: value)
    }
}

extension Okta.Token: LosslessStringConvertible {
    public init(_ description: Swift.String) {
        self.init(rawValue: description)
    }

    public var description: Swift.String { rawValue }
}
