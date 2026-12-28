import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Provisioning: Hashable, Sendable, JSON.Coded {
        public var action: Okta.Provisioning.Action?
        public var conditions: Okta.ProvisioningConditions?
        public var groups: Okta.ProvisioningGroups?
        @Named("profileMaster")
        public var profileMaster: Bool?

        public init(action: Okta.Provisioning.Action? = nil, conditions: Okta.ProvisioningConditions? = nil, groups: Okta.ProvisioningGroups? = nil, profileMaster: Bool? = nil) {
            self.action = action
            self.conditions = conditions
            self.groups = groups
            self.profileMaster = profileMaster
        }
    }
}

extension Okta.Provisioning.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTO": .auto
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "AUTO"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension Okta.Provisioning {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case disabled
        case other(String)
    }
}
