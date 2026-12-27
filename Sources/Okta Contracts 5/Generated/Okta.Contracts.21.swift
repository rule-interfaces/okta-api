public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types
public import Okta_Types_1

extension OktaContracts5.Api.V1.Ssf.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(_ query: OktaContracts5.Api.V1.Ssf.Stream.Status.Request.GetQuery) async throws(Okta.Failure) -> Okta.StreamStatus
        }
    }
}

extension OktaContracts5.Api.V1.Ssf.Stream.Status: HTTP.Interface {}

extension OktaContracts5.Api.V1.Ssf.Stream.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/ssf/stream/status"
        HTTP.Query.form(OktaContracts5.Api.V1.Ssf.Stream.Status.Request.GetQuery.self)
    }
}

extension OktaContracts5.Api.V1.Ssf.Stream.Status {
    public enum Request {}
}

extension OktaContracts5.Api.V1.Ssf.Stream.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var streamId: String

        public init(streamId: String) {
            self.streamId = streamId
        }
    }
}
