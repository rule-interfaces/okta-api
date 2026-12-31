import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OSVersion: Hashable, Sendable, JSON.Coded {
        @Named("dynamicVersionRequirement")
        public var dynamicVersionRequirement: Okta.OSVersion.DynamicVersionRequirement?
        public var minimum: String?

        public init(dynamicVersionRequirement: Okta.OSVersion.DynamicVersionRequirement? = nil, minimum: String? = nil) {
            self.dynamicVersionRequirement = dynamicVersionRequirement
            self.minimum = minimum
        }
    }
}

extension Okta.OSVersion.DynamicVersionRequirement.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MINIMUM": .minimum
            case "EXACT": .exact
            case "EXACT_ANY_SUPPORTED": .exactAnySupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .minimum: "MINIMUM"
        case .exact: "EXACT"
        case .exactAnySupported: "EXACT_ANY_SUPPORTED"
        case .other(let value): value
        }
    }
}

extension Okta.OSVersion.DynamicVersionRequirement {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case minimum
        case exact
        case exactAnySupported
        case other(String)
    }
}

extension Okta.OSVersion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DynamicVersionRequirement: Hashable, Sendable, JSON.Coded {
        public var type: Okta.OSVersion.DynamicVersionRequirement.TypeValue?
        @Named("distanceFromLatestMajor")
        public var distanceFromLatestMajor: Int64?
        @Named("latestSecurityPatch")
        public var latestSecurityPatch: Bool?

        public init(type: Okta.OSVersion.DynamicVersionRequirement.TypeValue? = nil, distanceFromLatestMajor: Int64? = nil, latestSecurityPatch: Bool? = nil) {
            self.type = type
            self.distanceFromLatestMajor = distanceFromLatestMajor
            self.latestSecurityPatch = latestSecurityPatch
        }
    }
}
