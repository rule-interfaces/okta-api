public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedPage: Hashable, Sendable, JSON.Coded {
        public var type: Okta.HostedPage.TypeValue
        public var url: String?

        public init(type: Okta.HostedPage.TypeValue, url: String? = nil) {
            self.type = type
            self.url = url
        }
    }
}

extension Okta.HostedPage.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXTERNALLY_HOSTED": .externallyHosted
            case "OKTA_DEFAULT": .oktaDefault
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .externallyHosted: "EXTERNALLY_HOSTED"
        case .oktaDefault: "OKTA_DEFAULT"
        case .other(let value): value
        }
    }
}

extension Okta.HostedPage {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case externallyHosted
        case oktaDefault
        case other(String)
    }
}
