import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IAMBundleEntitlement: Hashable, Sendable, JSON.Coded {
        @Named("resourceSets")
        public var resourceSets: [String]?
        public var role: String?
        public var targets: [String]?

        public init(resourceSets: [String]? = nil, role: String? = nil, targets: [String]? = nil) {
            self.resourceSets = resourceSets
            self.role = role
            self.targets = targets
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceConditions: Hashable, Sendable, JSON.Coded {
        @Named("Exclude")
        public var exclude: Okta.ResourceConditions.Exclude?

        public init(exclude: Okta.ResourceConditions.Exclude? = nil) {
            self.exclude = exclude
        }
    }
}

extension Okta.ResourceConditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Exclude: Hashable, Sendable, JSON.Coded {
        @Named("okta:ORN")
        public var oktaOrn: [String]?

        public init(oktaOrn: [String]? = nil) {
            self.oktaOrn = oktaOrn
        }
    }
}
