public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1

extension OktaContracts4.Api.V1.Idps.Credentials {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            var active: OktaContracts4.Api.V1.Idps.Credentials.Keys.Active { get }
            var generate: OktaContracts4.Api.V1.Idps.Credentials.Keys.Generate { get }
            func list(_ query: OktaContracts4.Api.V1.Idps.Credentials.Keys.Request.ListQuery) async throws(Okta.Failure) -> [Okta.IdPKeyCredential]
            func create(_ request: OktaContracts4.Api.V1.Idps.Credentials.Keys.Request.Create) async throws(Okta.Failure) -> Okta.IdPKeyCredential
            func get(kid: String) async throws(Okta.Failure) -> Okta.IdPKeyCredential
            func replace(kid: String, _ request: OktaContracts4.Api.V1.Idps.Credentials.Keys.Request.Replace) async throws(Okta.Failure) -> Okta.IdPKeyCredential
            func delete(kid: String) async throws(Okta.Failure)
            func list(idpId: String) async throws(Okta.Failure) -> [Okta.IdPKeyCredential]
            func get(idpId: String, kid: String) async throws(Okta.Failure) -> Okta.IdPKeyCredential
            func clone(idpId: String, kid: String, _ query: OktaContracts4.Api.V1.Idps.Credentials.Keys.Request.CloneQuery) async throws(Okta.Failure) -> Okta.IdPKeyCredential
        }
    }
}

extension OktaContracts4.Api.V1.Idps.Credentials.Keys: HTTP.Interface {}

extension OktaContracts4.Api.V1.Idps.Credentials.Keys.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/idps/credentials/keys"
        HTTP.Query.form(OktaContracts4.Api.V1.Idps.Credentials.Keys.Request.ListQuery.self)
    }
}

extension OktaContracts4.Api.V1.Idps.Credentials.Keys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/idps/credentials/keys"
        HTTP.Body.json(OktaContracts4.Api.V1.Idps.Credentials.Keys.Request.Create.self)
    }
}

extension OktaContracts4.Api.V1.Idps.Credentials.Keys.GetKid: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/idps/credentials/keys"
        \.kid
    }
}

extension OktaContracts4.Api.V1.Idps.Credentials.Keys.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/idps/credentials/keys"
        \.kid
        HTTP.Body.json(OktaContracts4.Api.V1.Idps.Credentials.Keys.Request.Replace.self)
    }
}

extension OktaContracts4.Api.V1.Idps.Credentials.Keys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/idps/credentials/keys"
        \.kid
    }
}

extension OktaContracts4.Api.V1.Idps.Credentials.Keys.ListIdpId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/idps"
        \.idpId
        "credentials/keys"
    }
}

extension OktaContracts4.Api.V1.Idps.Credentials.Keys.GetIdpId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/idps/{}/credentials/keys/active")
        "api/v1/idps"
        \.idpId
        "credentials/keys"
        \.kid
    }
}

extension OktaContracts4.Api.V1.Idps.Credentials.Keys.Clone: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/idps"
        \.idpId
        "credentials/keys"
        \.kid
        "clone"
        HTTP.Query.form(OktaContracts4.Api.V1.Idps.Credentials.Keys.Request.CloneQuery.self)
    }
}

extension OktaContracts4.Api.V1.Idps.Credentials.Keys {
    public enum Request {}
}

extension OktaContracts4.Api.V1.Idps.Credentials.Keys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int64?

        public init(after: String? = nil, limit: Int64? = nil) {
            self.after = after
            self.limit = limit
        }
    }
}

extension OktaContracts4.Api.V1.Idps.Credentials.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var x5c: [String]

        public init(x5c: [String]) {
            self.x5c = x5c
        }
    }
}

extension OktaContracts4.Api.V1.Idps.Credentials.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var e: String?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var kid: String?
        public var kty: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var n: String?
        public var use: String?
        public var x5c: [String]?
        @Named("x5t#S256")
        public var x5tS256: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            e: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            kid: String? = nil,
            kty: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            n: String? = nil,
            use: String? = nil,
            x5c: [String]? = nil,
            x5tS256: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.created = created
            self.e = e
            self.expiresAt = expiresAt
            self.kid = kid
            self.kty = kty
            self.lastUpdated = lastUpdated
            self.n = n
            self.use = use
            self.x5c = x5c
            self.x5tS256 = x5tS256
            self.additional = additional
        }
    }
}

extension OktaContracts4.Api.V1.Idps.Credentials.Keys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CloneQuery: Hashable, Sendable, Form.Coded {
        @Named("targetIdpId")
        public var targetIdpId: String

        public init(targetIdpId: String) {
            self.targetIdpId = targetIdpId
        }
    }
}
