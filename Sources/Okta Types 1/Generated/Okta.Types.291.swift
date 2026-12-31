public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PolicyUserNameTemplate: Hashable, Sendable, JSON.Coded {
        public var template: String?

        public init(template: String? = nil) {
            self.template = template
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamlSigningCredentials: Hashable, Sendable, JSON.Coded {
        public var kid: String?

        public init(kid: String? = nil) {
            self.kid = kid
        }
    }
}
