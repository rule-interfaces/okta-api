public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Compliance: Hashable, Sendable, JSON.Coded {
        public var fips: Okta.Compliance.Fips?

        public init(fips: Okta.Compliance.Fips? = nil) {
            self.fips = fips
        }
    }
}

extension Okta.Compliance.Fips {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPTIONAL": .optional
            case "REQUIRED": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .optional: "OPTIONAL"
        case .required: "REQUIRED"
        case .other(let value): value
        }
    }
}

extension Okta.Compliance {
    public enum Fips: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optional
        case required
        case other(String)
    }
}
