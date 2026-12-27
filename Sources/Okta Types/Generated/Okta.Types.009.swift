import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserProvisioningApplicationFeature: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: Okta.UserProvisioningApplicationFeature.Name?
        public var status: Okta.UserProvisioningApplicationFeature.Status?
        @Named("_links")
        public var links: Okta.LinksSelf?
        public var capabilities: Okta.CapabilitiesObject?

        public init(
            description: String? = nil,
            name: Okta.UserProvisioningApplicationFeature.Name? = nil,
            status: Okta.UserProvisioningApplicationFeature.Status? = nil,
            links: Okta.LinksSelf? = nil,
            capabilities: Okta.CapabilitiesObject? = nil
        ) {
            self.description = description
            self.name = name
            self.status = status
            self.links = links
            self.capabilities = capabilities
        }
    }
}

extension Okta.UserProvisioningApplicationFeature.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "USER_PROVISIONING": .userProvisioning
            case "INBOUND_PROVISIONING": .inboundProvisioning
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .userProvisioning: "USER_PROVISIONING"
        case .inboundProvisioning: "INBOUND_PROVISIONING"
        case .other(let value): value
        }
    }
}

extension Okta.UserProvisioningApplicationFeature.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLED": .disabled
            case "ENABLED": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "DISABLED"
        case .enabled: "ENABLED"
        case .other(let value): value
        }
    }
}

extension Okta.UserProvisioningApplicationFeature {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case userProvisioning
        case inboundProvisioning
        case other(String)
    }
}

extension Okta.UserProvisioningApplicationFeature {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}
