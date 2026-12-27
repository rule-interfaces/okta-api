import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension OktaContracts3.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EmailDomains: EmailDomains.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OktaContracts3.Api.V1.EmailDomains.Request.ListQuery) async throws(Okta.Failure) -> [Okta.EmailDomainResponseWithEmbedded]
            func create(
                _ query: OktaContracts3.Api.V1.EmailDomains.Request.CreateQuery,
                _ request: OktaContracts3.Api.V1.EmailDomains.Request.Create
            ) async throws(Okta.Failure) -> Okta.EmailDomainResponse
            func get(emailDomainId: String, _ query: OktaContracts3.Api.V1.EmailDomains.Request.GetQuery) async throws(Okta.Failure) -> Okta.EmailDomainResponseWithEmbedded
            func replace(
                emailDomainId: String,
                _ query: OktaContracts3.Api.V1.EmailDomains.Request.ReplaceQuery,
                _ request: OktaContracts3.Api.V1.EmailDomains.Request.Replace
            ) async throws(Okta.Failure) -> Okta.EmailDomainResponse
            func delete(emailDomainId: String, _ query: OktaContracts3.Api.V1.EmailDomains.Request.DeleteQuery) async throws(Okta.Failure)
            func verify(emailDomainId: String) async throws(Okta.Failure) -> Okta.EmailDomainResponse
        }
    }
}

extension OktaContracts3.Api.V1.EmailDomains: HTTP.Interface {}

extension OktaContracts3.Api.V1.EmailDomains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/email-domains"
        HTTP.Query.form(OktaContracts3.Api.V1.EmailDomains.Request.ListQuery.self)
    }
}

extension OktaContracts3.Api.V1.EmailDomains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/email-domains"
        HTTP.Query.form(OktaContracts3.Api.V1.EmailDomains.Request.CreateQuery.self)
        HTTP.Body.json(OktaContracts3.Api.V1.EmailDomains.Request.Create.self)
    }
}

extension OktaContracts3.Api.V1.EmailDomains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/email-domains"
        \.emailDomainId
        HTTP.Query.form(OktaContracts3.Api.V1.EmailDomains.Request.GetQuery.self)
    }
}

extension OktaContracts3.Api.V1.EmailDomains.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/email-domains"
        \.emailDomainId
        HTTP.Query.form(OktaContracts3.Api.V1.EmailDomains.Request.ReplaceQuery.self)
        HTTP.Body.json(OktaContracts3.Api.V1.EmailDomains.Request.Replace.self)
    }
}

extension OktaContracts3.Api.V1.EmailDomains.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/email-domains"
        \.emailDomainId
        HTTP.Query.form(OktaContracts3.Api.V1.EmailDomains.Request.DeleteQuery.self).atLeast(1, "expand") { $0.expand?.elements.count }
    }
}

extension OktaContracts3.Api.V1.EmailDomains.Verify: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/email-domains"
        \.emailDomainId
        "verify"
    }
}

extension OktaContracts3.Api.V1.EmailDomains {
    public enum Request {}
}

extension OktaContracts3.Api.V1.EmailDomains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var expand: Okta.Joined<String>?

        public init(expand: Okta.Joined<String>? = nil) {
            self.expand = expand
        }
    }
}

extension OktaContracts3.Api.V1.EmailDomains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var expand: Okta.Joined<String>?

        public init(expand: Okta.Joined<String>? = nil) {
            self.expand = expand
        }
    }
}

extension OktaContracts3.Api.V1.EmailDomains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("brandId")
        public var brandId: String
        public var domain: String
        @Named("displayName")
        public var displayName: String
        @Named("userName")
        public var userName: String
        @Named("validationSubdomain")
        public var validationSubdomain: String?

        public init(brandId: String, domain: String, displayName: String, userName: String, validationSubdomain: String? = nil) {
            self.brandId = brandId
            self.domain = domain
            self.displayName = displayName
            self.userName = userName
            self.validationSubdomain = validationSubdomain
        }
    }
}

extension OktaContracts3.Api.V1.EmailDomains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: Okta.Joined<String>?

        public init(expand: Okta.Joined<String>? = nil) {
            self.expand = expand
        }
    }
}

extension OktaContracts3.Api.V1.EmailDomains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var expand: Okta.Joined<String>?

        public init(expand: Okta.Joined<String>? = nil) {
            self.expand = expand
        }
    }
}

extension OktaContracts3.Api.V1.EmailDomains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        @Named("userName")
        public var userName: String

        public init(displayName: String, userName: String) {
            self.displayName = displayName
            self.userName = userName
        }
    }
}

extension OktaContracts3.Api.V1.EmailDomains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var expand: Okta.Joined<String>?

        public init(expand: Okta.Joined<String>? = nil) {
            self.expand = expand
        }
    }
}
