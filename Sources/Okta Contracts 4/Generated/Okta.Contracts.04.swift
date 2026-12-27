public import Byte
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types
public import Okta_Types_1

extension OktaContracts4.Api.V1.Idps.Credentials.Csrs.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Publish: Publish.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(idpId: String, idpCsrId: String, _ request: [Byte]) async throws(Okta.Failure) -> Okta.IdPKeyCredential
        }
    }
}

extension OktaContracts4.Api.V1.Idps.Credentials.Csrs.Lifecycle.Publish: HTTP.Interface {}

extension OktaContracts4.Api.V1.Idps.Credentials.Csrs.Lifecycle.Publish.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/idps"
        \.idpId
        "credentials/csrs"
        \.idpCsrId
        "lifecycle/publish"
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "pkix-cert"))
    }
}
