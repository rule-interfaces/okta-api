import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentSecurityPolicySetting: Hashable, Sendable, JSON.Coded {
        public var mode: Okta.ContentSecurityPolicySetting.Mode?
        @Named("reportUri")
        public var reportUri: String?
        @Named("srcList")
        public var srcList: [String]?

        public init(mode: Okta.ContentSecurityPolicySetting.Mode? = nil, reportUri: String? = nil, srcList: [String]? = nil) {
            self.mode = mode
            self.reportUri = reportUri
            self.srcList = srcList
        }
    }
}

extension Okta.ContentSecurityPolicySetting.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enforced": .enforced
            case "report_only": .reportOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enforced: "enforced"
        case .reportOnly: "report_only"
        case .other(let value): value
        }
    }
}

extension Okta.ContentSecurityPolicySetting {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enforced
        case reportOnly
        case other(String)
    }
}
