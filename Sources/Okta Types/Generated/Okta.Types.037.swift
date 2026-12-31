public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainListResponse: Hashable, Sendable, JSON.Coded {
        public var domains: [Okta.DomainResponse]?

        public init(domains: [Okta.DomainResponse]? = nil) {
            self.domains = domains
        }
    }
}
