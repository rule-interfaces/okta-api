import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OSVersionConstraint: Hashable, Sendable, JSON.Coded {
        @Named("majorVersionConstraint")
        public var majorVersionConstraint: Okta.OSVersionConstraint.MajorVersionConstraint
        @Named("dynamicVersionRequirement")
        public var dynamicVersionRequirement: Okta.OSVersionConstraint.DynamicVersionRequirement?
        public var minimum: String?

        public init(
            majorVersionConstraint: Okta.OSVersionConstraint.MajorVersionConstraint,
            dynamicVersionRequirement: Okta.OSVersionConstraint.DynamicVersionRequirement? = nil,
            minimum: String? = nil
        ) {
            self.majorVersionConstraint = majorVersionConstraint
            self.dynamicVersionRequirement = dynamicVersionRequirement
            self.minimum = minimum
        }
    }
}

extension Okta.OSVersionConstraint.DynamicVersionRequirement.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MINIMUM": .minimum
            case "EXACT": .exact
            case "EXACT_ANY_SUPPORTED": .exactAnySupported
            case "NOT_ALLOWED": .notAllowed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .minimum: "MINIMUM"
        case .exact: "EXACT"
        case .exactAnySupported: "EXACT_ANY_SUPPORTED"
        case .notAllowed: "NOT_ALLOWED"
        case .other(let value): value
        }
    }
}

extension Okta.OSVersionConstraint.DynamicVersionRequirement {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case minimum
        case exact
        case exactAnySupported
        case notAllowed
        case other(String)
    }
}

extension Okta.OSVersionConstraint.MajorVersionConstraint {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WINDOWS_11": .windows11
            case "WINDOWS_10": .windows10
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .windows11: "WINDOWS_11"
        case .windows10: "WINDOWS_10"
        case .other(let value): value
        }
    }
}

extension Okta.OSVersionConstraint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DynamicVersionRequirement: Hashable, Sendable, JSON.Coded {
        public var type: Okta.OSVersionConstraint.DynamicVersionRequirement.TypeValue?
        @Named("distanceFromLatestMajor")
        public var distanceFromLatestMajor: Int64?
        @Named("latestSecurityPatch")
        public var latestSecurityPatch: Bool?

        public init(type: Okta.OSVersionConstraint.DynamicVersionRequirement.TypeValue? = nil, distanceFromLatestMajor: Int64? = nil, latestSecurityPatch: Bool? = nil) {
            self.type = type
            self.distanceFromLatestMajor = distanceFromLatestMajor
            self.latestSecurityPatch = latestSecurityPatch
        }
    }
}

extension Okta.OSVersionConstraint {
    public enum MajorVersionConstraint: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case windows11
        case windows10
        case other(String)
    }
}
