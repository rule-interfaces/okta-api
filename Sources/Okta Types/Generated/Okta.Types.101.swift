import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityEventsProviderResponse: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var settings: Okta.SecurityEventsProviderSettingsResponse?
        public var status: Okta.SecurityEventsProviderResponse.Status?
        public var type: String?
        @Named("_links")
        public var links: Okta.LinksSelfAndLifecycle?

        public init(
            id: String? = nil,
            name: String? = nil,
            settings: Okta.SecurityEventsProviderSettingsResponse? = nil,
            status: Okta.SecurityEventsProviderResponse.Status? = nil,
            type: String? = nil,
            links: Okta.LinksSelfAndLifecycle? = nil
        ) {
            self.id = id
            self.name = name
            self.settings = settings
            self.status = status
            self.type = type
            self.links = links
        }
    }
}

extension Okta.SecurityEventsProviderResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension Okta.SecurityEventsProviderResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
