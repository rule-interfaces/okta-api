public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppAndInstanceConditionEvaluatorAppOrInstance: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var type: Okta.AppAndInstanceConditionEvaluatorAppOrInstance.TypeValue?

        public init(id: String? = nil, name: String? = nil, type: Okta.AppAndInstanceConditionEvaluatorAppOrInstance.TypeValue? = nil) {
            self.id = id
            self.name = name
            self.type = type
        }
    }
}

extension Okta.AppAndInstanceConditionEvaluatorAppOrInstance.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APP": .app
            case "APP_TYPE": .appType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .app: "APP"
        case .appType: "APP_TYPE"
        case .other(let value): value
        }
    }
}

extension Okta.AppAndInstanceConditionEvaluatorAppOrInstance {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case appType
        case other(String)
    }
}
