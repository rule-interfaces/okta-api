import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OptInStatusResponse: Hashable, Sendable, JSON.Coded {
        @Named("optInStatus")
        public var optInStatus: Okta.OptInStatusResponse.OptInStatus?
        @Named("_links")
        public var links: Okta.OptInStatusResponse.Links?

        public init(optInStatus: Okta.OptInStatusResponse.OptInStatus? = nil, links: Okta.OptInStatusResponse.Links? = nil) {
            self.optInStatus = optInStatus
            self.links = links
        }
    }
}

extension Okta.OptInStatusResponse.OptInStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPTING_IN": .optingIn
            case "OPTED_IN": .optedIn
            case "OPTING_OUT": .optingOut
            case "OPTED_OUT": .optedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .optingIn: "OPTING_IN"
        case .optedIn: "OPTED_IN"
        case .optingOut: "OPTING_OUT"
        case .optedOut: "OPTED_OUT"
        case .other(let value): value
        }
    }
}

extension Okta.OptInStatusResponse {
    public enum OptInStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optingIn
        case optedIn
        case optingOut
        case optedOut
        case other(String)
    }
}

extension Okta.OptInStatusResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        @Named("optInStatus")
        public var optInStatus: Okta.HrefObject?

        public init(optInStatus: Okta.HrefObject? = nil) {
            self.optInStatus = optInStatus
        }
    }
}
