import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnrollmentActivationResponse: Hashable, Sendable, JSON.Coded {
        @Named("authenticatorEnrollmentIds")
        public var authenticatorEnrollmentIds: [String]?
        @Named("fulfillmentProvider")
        public var fulfillmentProvider: String?
        @Named("userId")
        public var userId: String?

        public init(authenticatorEnrollmentIds: [String]? = nil, fulfillmentProvider: String? = nil, userId: String? = nil) {
            self.authenticatorEnrollmentIds = authenticatorEnrollmentIds
            self.fulfillmentProvider = fulfillmentProvider
            self.userId = userId
        }
    }
}
