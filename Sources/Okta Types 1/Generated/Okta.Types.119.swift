public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppUserPasswordCredential: Hashable, Sendable, JSON.Coded {
        public var value: String?

        public init(value: String? = nil) {
            self.value = value
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppUserProfileRequestPayload: Hashable, Sendable, JSON.Coded {
        public var profile: JSON?

        public init(profile: JSON? = nil) {
            self.profile = profile
        }
    }
}
