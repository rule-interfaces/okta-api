import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserBlock: Hashable, Sendable, JSON.Coded {
        @Named("appliesTo")
        public var appliesTo: Okta.UserBlock.AppliesTo?
        public var type: String?

        public init(appliesTo: Okta.UserBlock.AppliesTo? = nil, type: String? = nil) {
            self.appliesTo = appliesTo
            self.type = type
        }
    }
}

extension Okta.UserBlock.AppliesTo {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANY_DEVICES": .anyDevices
            case "UNKNOWN_DEVICES": .unknownDevices
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anyDevices: "ANY_DEVICES"
        case .unknownDevices: "UNKNOWN_DEVICES"
        case .other(let value): value
        }
    }
}

extension Okta.UserBlock {
    public enum AppliesTo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anyDevices
        case unknownDevices
        case other(String)
    }
}
