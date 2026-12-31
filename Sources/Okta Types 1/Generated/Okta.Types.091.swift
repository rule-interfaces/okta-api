public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordCredential: Hashable, Sendable, JSON.Coded {
        public var hash: Okta.PasswordCredentialHash?
        public var hook: Okta.PasswordCredentialHook?
        public var value: String?

        public init(hash: Okta.PasswordCredentialHash? = nil, hook: Okta.PasswordCredentialHook? = nil, value: String? = nil) {
            self.hash = hash
            self.hook = hook
            self.value = value
        }
    }
}
