public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfServicePasswordResetAction: Hashable, Sendable, JSON.Coded {
        public var access: Okta.SelfServicePasswordResetAction.Access?
        public var requirement: Okta.SsprRequirement?
        public var settings: Okta.SsprSettings?
        public var type: String?

        public init(access: Okta.SelfServicePasswordResetAction.Access? = nil, requirement: Okta.SsprRequirement? = nil, settings: Okta.SsprSettings? = nil, type: String? = nil) {
            self.access = access
            self.requirement = requirement
            self.settings = settings
            self.type = type
        }
    }
}

extension Okta.SelfServicePasswordResetAction.Access {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW": .allow
            case "DENY": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "ALLOW"
        case .deny: "DENY"
        case .other(let value): value
        }
    }
}

extension Okta.SelfServicePasswordResetAction {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case other(String)
    }
}
