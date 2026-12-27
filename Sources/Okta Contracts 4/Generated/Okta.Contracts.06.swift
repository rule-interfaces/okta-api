import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension OktaContracts4.Api.V1.Idps.Credentials {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Csrs: Csrs.Interface, Sendable {
        public protocol Interface {
            var lifecycle: OktaContracts4.Api.V1.Idps.Credentials.Csrs.Lifecycle { get }
            func list(idpId: String) async throws(Okta.Failure) -> [Okta.IdPCsr]
            func create(idpId: String, _ request: OktaContracts4.Api.V1.Idps.Credentials.Csrs.Request.Create) async throws(Okta.Failure) -> Okta.IdPCsr
            func get(idpId: String, idpCsrId: String) async throws(Okta.Failure) -> Okta.IdPCsr
            func delete(idpId: String, idpCsrId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts4.Api.V1.Idps.Credentials.Csrs: HTTP.Interface {}

extension OktaContracts4.Api.V1.Idps.Credentials.Csrs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/idps"
        \.idpId
        "credentials/csrs"
    }
}

extension OktaContracts4.Api.V1.Idps.Credentials.Csrs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/idps"
        \.idpId
        "credentials/csrs"
        HTTP.Body.json(OktaContracts4.Api.V1.Idps.Credentials.Csrs.Request.Create.self)
    }
}

extension OktaContracts4.Api.V1.Idps.Credentials.Csrs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/idps"
        \.idpId
        "credentials/csrs"
        \.idpCsrId
    }
}

extension OktaContracts4.Api.V1.Idps.Credentials.Csrs.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/idps"
        \.idpId
        "credentials/csrs"
        \.idpCsrId
    }
}

extension OktaContracts4.Api.V1.Idps.Credentials.Csrs {
    public enum Request {}
}

extension OktaContracts4.Api.V1.Idps.Credentials.Csrs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var subject: Okta.CsrMetadataSubject?
        @Named("subjectAltNames")
        public var subjectAltNames: Okta.CsrMetadataSubjectAltNames?

        public init(subject: Okta.CsrMetadataSubject? = nil, subjectAltNames: Okta.CsrMetadataSubjectAltNames? = nil) {
            self.subject = subject
            self.subjectAltNames = subjectAltNames
        }
    }
}
