import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceProvider: Hashable, Sendable, JSON.Coded {
        public var payload: Okta.OktaVerifyPayload?
        @Named("payloadVersion")
        public var payloadVersion: String?
        public var provider: String?

        public init(payload: Okta.OktaVerifyPayload? = nil, payloadVersion: String? = nil, provider: String? = nil) {
            self.payload = payload
            self.payloadVersion = payloadVersion
            self.provider = provider
        }
    }
}
