public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenIdConnectApplicationSettingsRefreshToken: Hashable, Sendable, JSON.Coded {
        public var rotationType: Okta.OpenIdConnectApplicationSettingsRefreshToken.RotationType
        public var leeway: Int64?

        public init(rotationType: Okta.OpenIdConnectApplicationSettingsRefreshToken.RotationType, leeway: Int64? = nil) {
            self.rotationType = rotationType
            self.leeway = leeway
        }
    }
}

extension Okta.OpenIdConnectApplicationSettingsRefreshToken.RotationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ROTATE": .rotate
            case "STATIC": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rotate: "ROTATE"
        case .`static`: "STATIC"
        case .other(let value): value
        }
    }
}

extension Okta.OpenIdConnectApplicationSettingsRefreshToken {
    public enum RotationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rotate
        case `static`
        case other(String)
    }
}
