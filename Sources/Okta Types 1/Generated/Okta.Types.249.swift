public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LifecycleCreateSettingObject: Hashable, Sendable, JSON.Coded {
        public var status: Okta.LifecycleCreateSettingObject.Status?

        public init(status: Okta.LifecycleCreateSettingObject.Status? = nil) {
            self.status = status
        }
    }
}

extension Okta.LifecycleCreateSettingObject.Status {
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

extension Okta.LifecycleCreateSettingObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}
