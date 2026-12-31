import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProvisioningConnectionResponseProfile: Hashable, Sendable, JSON.Coded {
        @Named("authScheme")
        public var authScheme: Okta.ProvisioningConnectionResponseProfile.AuthScheme
        public var signing: Okta.Org2OrgProvisioningOAuthSigningSettings?

        public init(authScheme: Okta.ProvisioningConnectionResponseProfile.AuthScheme, signing: Okta.Org2OrgProvisioningOAuthSigningSettings? = nil) {
            self.authScheme = authScheme
            self.signing = signing
        }
    }
}

extension Okta.ProvisioningConnectionResponseProfile.AuthScheme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OAUTH2": .oauth2
            case "TOKEN": .token
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oauth2: "OAUTH2"
        case .token: "TOKEN"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Okta.ProvisioningConnectionResponseProfile {
    public enum AuthScheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oauth2
        case token
        case unknown
        case other(String)
    }
}
