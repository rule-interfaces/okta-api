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

extension OktaContracts1.Api.V1.Apps.Credentials.Csrs.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Publish: Publish.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(appId: String, csrId: String, _ request: [Byte]) async throws(Okta.Failure) -> Okta.JsonWebKey
            func pkixCert(appId: String, csrId: String, _ request: [Byte]) async throws(Okta.Failure) -> Okta.JsonWebKey
            func pemFile(appId: String, csrId: String, _ request: [Byte]) async throws(Okta.Failure) -> Okta.JsonWebKey
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Csrs.Lifecycle.Publish: HTTP.Interface {}

extension OktaContracts1.Api.V1.Apps.Credentials.Csrs.Lifecycle.Publish.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/apps"
        \.appId
        "credentials/csrs"
        \.csrId
        "lifecycle/publish"
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "x-x509-ca-cert"))
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Csrs.Lifecycle.Publish.PkixCert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/apps"
        \.appId
        "credentials/csrs"
        \.csrId
        "lifecycle/publish"
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "Content-Type"), .init(unchecked: "application/pkix-cert"))
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "pkix-cert"))
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Csrs.Lifecycle.Publish.PemFile: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/apps"
        \.appId
        "credentials/csrs"
        \.csrId
        "lifecycle/publish"
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "Content-Type"), .init(unchecked: "application/x-pem-file"))
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "x-pem-file"))
    }
}
