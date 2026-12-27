import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FailoverRequestSchema: Hashable, Sendable, JSON.Coded {
        public var domains: [String]?

        public init(domains: [String]? = nil) {
            self.domains = domains
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DRStatusItem: Hashable, Sendable, JSON.Coded {
        public var domain: String?
        @Named("isFailedOver")
        public var isFailedOver: Bool?

        public init(domain: String? = nil, isFailedOver: Bool? = nil) {
            self.domain = domain
            self.isFailedOver = isFailedOver
        }
    }
}
