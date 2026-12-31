import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealmProfile: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var domains: [String]?
        @Named("realmType")
        public var realmType: Okta.RealmProfile.RealmType?

        public init(name: String, domains: [String]? = nil, realmType: Okta.RealmProfile.RealmType? = nil) {
            self.name = name
            self.domains = domains
            self.realmType = realmType
        }
    }
}

extension Okta.RealmProfile.RealmType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PARTNER": .partner
            case "DEFAULT": .`default`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .partner: "PARTNER"
        case .`default`: "DEFAULT"
        case .other(let value): value
        }
    }
}

extension Okta.RealmProfile {
    public enum RealmType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case partner
        case `default`
        case other(String)
    }
}
