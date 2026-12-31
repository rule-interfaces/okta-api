import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Org2OrgProvisioningOAuthSigningSettings: Hashable, Sendable, JSON.Coded {
        @Named("rotationMode")
        public var rotationMode: Okta.Org2OrgProvisioningOAuthSigningSettings.RotationMode

        public init(rotationMode: Okta.Org2OrgProvisioningOAuthSigningSettings.RotationMode) {
            self.rotationMode = rotationMode
        }
    }
}

extension Okta.Org2OrgProvisioningOAuthSigningSettings.RotationMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTO": .auto
            case "MANUAL": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "AUTO"
        case .manual: "MANUAL"
        case .other(let value): value
        }
    }
}

extension Okta.Org2OrgProvisioningOAuthSigningSettings {
    public enum RotationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case manual
        case other(String)
    }
}
