import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboundProvisioningApplicationFeature: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: Okta.InboundProvisioningApplicationFeature.Name?
        public var status: Okta.InboundProvisioningApplicationFeature.Status?
        @Named("_links")
        public var links: Okta.LinksSelf?
        public var capabilities: Okta.CapabilitiesInboundProvisioningObject?

        public init(
            description: String? = nil,
            name: Okta.InboundProvisioningApplicationFeature.Name? = nil,
            status: Okta.InboundProvisioningApplicationFeature.Status? = nil,
            links: Okta.LinksSelf? = nil,
            capabilities: Okta.CapabilitiesInboundProvisioningObject? = nil
        ) {
            self.description = description
            self.name = name
            self.status = status
            self.links = links
            self.capabilities = capabilities
        }
    }
}

extension Okta.InboundProvisioningApplicationFeature.Name {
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

extension Okta.InboundProvisioningApplicationFeature.Status {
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

extension Okta.InboundProvisioningApplicationFeature {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case userProvisioning
        case inboundProvisioning
        case other(String)
    }
}

extension Okta.InboundProvisioningApplicationFeature {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}
