import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnrollmentInitializationResponse: Hashable, Sendable, JSON.Coded {
        @Named("credRequests")
        public var credRequests: [Okta.WebAuthnCredRequest]?
        @Named("fulfillmentProvider")
        public var fulfillmentProvider: String?
        @Named("pinRequestJwe")
        public var pinRequestJwe: String?
        @Named("userId")
        public var userId: String?

        public init(credRequests: [Okta.WebAuthnCredRequest]? = nil, fulfillmentProvider: String? = nil, pinRequestJwe: String? = nil, userId: String? = nil) {
            self.credRequests = credRequests
            self.fulfillmentProvider = fulfillmentProvider
            self.pinRequestJwe = pinRequestJwe
            self.userId = userId
        }
    }
}
