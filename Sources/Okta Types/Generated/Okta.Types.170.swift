import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SsprRequirement: Hashable, Sendable, JSON.Coded {
        @Named("accessControl")
        public var accessControl: Okta.SsprRequirement.AccessControl?
        public var primary: Okta.SsprPrimaryRequirement?
        @Named("stepUp")
        public var stepUp: Okta.SsprStepUpRequirement?

        public init(accessControl: Okta.SsprRequirement.AccessControl? = nil, primary: Okta.SsprPrimaryRequirement? = nil, stepUp: Okta.SsprStepUpRequirement? = nil) {
            self.accessControl = accessControl
            self.primary = primary
            self.stepUp = stepUp
        }
    }
}

extension Okta.SsprRequirement.AccessControl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTH_POLICY": .authPolicy
            case "LEGACY": .legacy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authPolicy: "AUTH_POLICY"
        case .legacy: "LEGACY"
        case .other(let value): value
        }
    }
}

extension Okta.SsprRequirement {
    public enum AccessControl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authPolicy
        case legacy
        case other(String)
    }
}
