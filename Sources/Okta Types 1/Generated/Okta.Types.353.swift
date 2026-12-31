public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenIdConnectApplicationIdpInitiatedLogin: Hashable, Sendable, JSON.Coded {
        public var mode: Okta.OpenIdConnectApplicationIdpInitiatedLogin.Mode
        public var defaultScope: [String]?

        public init(mode: Okta.OpenIdConnectApplicationIdpInitiatedLogin.Mode, defaultScope: [String]? = nil) {
            self.mode = mode
            self.defaultScope = defaultScope
        }
    }
}

extension Okta.OpenIdConnectApplicationIdpInitiatedLogin.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLED": .disabled
            case "SPEC": .spec
            case "OKTA": .okta
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "DISABLED"
        case .spec: "SPEC"
        case .okta: "OKTA"
        case .other(let value): value
        }
    }
}

extension Okta.OpenIdConnectApplicationIdpInitiatedLogin {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case spec
        case okta
        case other(String)
    }
}
