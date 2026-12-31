public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelBinding: Hashable, Sendable, JSON.Coded {
        public var required: Okta.ChannelBinding.Required?
        public var style: String?

        public init(required: Okta.ChannelBinding.Required? = nil, style: String? = nil) {
            self.required = required
            self.style = style
        }
    }
}

extension Okta.ChannelBinding.Required {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALWAYS": .always
            case "HIGH_RISK_ONLY": .highRiskOnly
            case "NEVER": .never
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .always: "ALWAYS"
        case .highRiskOnly: "HIGH_RISK_ONLY"
        case .never: "NEVER"
        case .other(let value): value
        }
    }
}

extension Okta.ChannelBinding {
    public enum Required: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case highRiskOnly
        case never
        case other(String)
    }
}
