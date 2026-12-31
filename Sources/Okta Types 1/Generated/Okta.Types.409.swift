import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformConditionEvaluatorPlatformOperatingSystemVersion: Hashable, Sendable, JSON.Coded {
        @Named("matchType")
        public var matchType: Okta.PlatformConditionEvaluatorPlatformOperatingSystemVersion.MatchType?
        public var value: String?

        public init(matchType: Okta.PlatformConditionEvaluatorPlatformOperatingSystemVersion.MatchType? = nil, value: String? = nil) {
            self.matchType = matchType
            self.value = value
        }
    }
}

extension Okta.PlatformConditionEvaluatorPlatformOperatingSystemVersion.MatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXPRESSION": .expression
            case "SEMVER": .semver
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .expression: "EXPRESSION"
        case .semver: "SEMVER"
        case .other(let value): value
        }
    }
}

extension Okta.PlatformConditionEvaluatorPlatformOperatingSystemVersion {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case expression
        case semver
        case other(String)
    }
}
