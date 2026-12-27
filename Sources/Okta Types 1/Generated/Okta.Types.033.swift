import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupQueryResponse: Hashable, Sendable, JSON.Coded {
        @Named("resultId")
        public var resultId: String?

        public init(resultId: String? = nil) {
            self.resultId = resultId
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupProfileResult: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var profile: JSON?

        public init(id: String? = nil, profile: JSON? = nil) {
            self.id = id
            self.profile = profile
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FailbackRequestSchema: Hashable, Sendable, JSON.Coded {
        public var domains: [String]?

        public init(domains: [String]? = nil) {
            self.domains = domains
        }
    }
}
