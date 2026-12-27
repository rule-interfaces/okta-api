public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types

extension OktaContracts4.Api.V1.Meta.Schemas {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LogStream: LogStream.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Okta.Failure) -> [Okta.LogStreamSchema]
            func get(logStreamType: String) async throws(Okta.Failure) -> Okta.LogStreamSchema
        }
    }
}

extension OktaContracts4.Api.V1.Meta.Schemas.LogStream: HTTP.Interface {}

extension OktaContracts4.Api.V1.Meta.Schemas.LogStream.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/meta/schemas/logStream"
    }
}

extension OktaContracts4.Api.V1.Meta.Schemas.LogStream.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/meta/schemas/logStream"
        \.logStreamType
    }
}
