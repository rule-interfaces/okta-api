import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProfileMappingProperty: Hashable, Sendable, JSON.Coded {
        public var expression: String?
        @Named("pushStatus")
        public var pushStatus: Okta.ProfileMappingProperty.PushStatus?

        public init(expression: String? = nil, pushStatus: Okta.ProfileMappingProperty.PushStatus? = nil) {
            self.expression = expression
            self.pushStatus = pushStatus
        }
    }
}

extension Okta.ProfileMappingProperty.PushStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DONT_PUSH": .dontPush
            case "PUSH": .push
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dontPush: "DONT_PUSH"
        case .push: "PUSH"
        case .other(let value): value
        }
    }
}

extension Okta.ProfileMappingProperty {
    public enum PushStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dontPush
        case push
        case other(String)
    }
}
