import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var recipients: Okta.EmailSettingsResponse.Recipients?
        @Named("_links")
        public var links: Okta.EmailSettingsResponse.Links?

        public init(recipients: Okta.EmailSettingsResponse.Recipients? = nil, links: Okta.EmailSettingsResponse.Links? = nil) {
            self.recipients = recipients
            self.links = links
        }
    }
}

extension Okta.EmailSettingsResponse.Recipients {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_USERS": .allUsers
            case "ADMINS_ONLY": .adminsOnly
            case "NO_USERS": .noUsers
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allUsers: "ALL_USERS"
        case .adminsOnly: "ADMINS_ONLY"
        case .noUsers: "NO_USERS"
        case .other(let value): value
        }
    }
}

extension Okta.EmailSettingsResponse {
    public enum Recipients: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allUsers
        case adminsOnly
        case noUsers
        case other(String)
    }
}

extension Okta.EmailSettingsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObject?
        public var template: Okta.HrefObject?

        public init(self _self: Okta.HrefObject? = nil, template: Okta.HrefObject? = nil) {
            self.`self` = _self
            self.template = template
        }
    }
}
