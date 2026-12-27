public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types

extension OktaContracts5.Api.V1.Ssf.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verification: Verification.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OktaContracts5.Api.V1.Ssf.Stream.Verification.Request.Create) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts5.Api.V1.Ssf.Stream.Verification: HTTP.Interface {}

extension OktaContracts5.Api.V1.Ssf.Stream.Verification.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/ssf/stream/verification"
        HTTP.Body.json(OktaContracts5.Api.V1.Ssf.Stream.Verification.Request.Create.self)
    }
}

extension OktaContracts5.Api.V1.Ssf.Stream.Verification {
    public enum Request {}
}

extension OktaContracts5.Api.V1.Ssf.Stream.Verification.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var streamId: String
        public var state: String?

        public init(streamId: String, state: String? = nil) {
            self.streamId = streamId
            self.state = state
        }
    }
}
