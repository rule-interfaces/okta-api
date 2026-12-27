import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProvisioningConnectionResponse: Hashable, Sendable, JSON.Coded {
        public var profile: Okta.ProvisioningConnectionResponseProfile
        public var status: Okta.ProvisioningConnectionResponse.Status
        @Named("authScheme")
        public var authScheme: String?
        @Named("baseUrl")
        public var baseUrl: String?
        @Named("_links")
        public var links: Okta.LinksSelfLifecycleAndAuthorize?

        public init(
            profile: Okta.ProvisioningConnectionResponseProfile,
            status: Okta.ProvisioningConnectionResponse.Status,
            authScheme: String? = nil,
            baseUrl: String? = nil,
            links: Okta.LinksSelfLifecycleAndAuthorize? = nil
        ) {
            self.profile = profile
            self.status = status
            self.authScheme = authScheme
            self.baseUrl = baseUrl
            self.links = links
        }
    }
}

extension Okta.ProvisioningConnectionResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLED": .disabled
            case "ENABLED": .enabled
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "DISABLED"
        case .enabled: "ENABLED"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Okta.ProvisioningConnectionResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case unknown
        case other(String)
    }
}
