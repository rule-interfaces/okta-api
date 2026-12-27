public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuthCredentials: Hashable, Sendable, JSON.Coded {
        public var client: Okta.OAuthCredentialsClient?
        public var signing: Okta.AppleClientSigning?

        public init(client: Okta.OAuthCredentialsClient? = nil, signing: Okta.AppleClientSigning? = nil) {
            self.client = client
            self.signing = signing
        }
    }
}
