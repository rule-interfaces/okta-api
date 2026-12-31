public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkZoneAddress: Hashable, Sendable, JSON.Coded {
        public var type: Okta.NetworkZoneAddress.TypeValue?
        public var value: String?

        public init(type: Okta.NetworkZoneAddress.TypeValue? = nil, value: String? = nil) {
            self.type = type
            self.value = value
        }
    }
}

extension Okta.NetworkZoneAddress.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CIDR": .cidr
            case "RANGE": .range
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cidr: "CIDR"
        case .range: "RANGE"
        case .other(let value): value
        }
    }
}

extension Okta.NetworkZoneAddress {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cidr
        case range
        case other(String)
    }
}
