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

extension OktaContracts3.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EmailServers: EmailServers.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Okta.Failure) -> Okta.EmailServerListResponse
            func create(_ request: OktaContracts3.Api.V1.EmailServers.Request.CreateBody) async throws(Okta.Failure) -> Okta.BaseEmailServer
            func get(emailServerId: String) async throws(Okta.Failure) -> OktaContracts3.Api.V1.EmailServers.Reply.GetEmailServerId
            func update(emailServerId: String, _ request: OktaContracts3.Api.V1.EmailServers.Request.UpdateBody) async throws(Okta.Failure) -> OktaContracts3.Api.V1.EmailServers.Reply.Update
            func delete(emailServerId: String) async throws(Okta.Failure)
            func test(emailServerId: String, _ request: OktaContracts3.Api.V1.EmailServers.Request.Test) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts3.Api.V1.EmailServers: HTTP.Interface {}

extension OktaContracts3.Api.V1.EmailServers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/email-servers"
    }
}

extension OktaContracts3.Api.V1.EmailServers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/email-servers"
        HTTP.Body.json(OktaContracts3.Api.V1.EmailServers.Request.CreateBody.self)
    }
}

extension OktaContracts3.Api.V1.EmailServers.GetEmailServerId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/email-servers"
        \.emailServerId
    }
}

extension OktaContracts3.Api.V1.EmailServers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/email-servers"
        \.emailServerId
        HTTP.Body.json(OktaContracts3.Api.V1.EmailServers.Request.UpdateBody.self)
    }
}

extension OktaContracts3.Api.V1.EmailServers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/email-servers"
        \.emailServerId
    }
}

extension OktaContracts3.Api.V1.EmailServers.Test: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/email-servers"
        \.emailServerId
        "test"
        HTTP.Body.json(OktaContracts3.Api.V1.EmailServers.Request.Test.self)
    }
}

extension OktaContracts3.Api.V1.EmailServers {
    public enum Request {}
}

extension OktaContracts3.Api.V1.EmailServers.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case basicSmtpAuthCreate(Okta.BASICSMTPAUTHCREATE)
        indirect case oauth2ClientCredentialsCreate(Okta.OAUTH2CLIENTCREDENTIALSCREATE)
        indirect case oauth2JwtBearerGrantCreate(Okta.OAUTH2JWTBEARERGRANTCREATE)
        case other(JSON)
    }
}

extension OktaContracts3.Api.V1.EmailServers.Request {
    public enum UpdateBody: Hashable, Sendable, JSON.Coded {
        indirect case basicSmtpAuth(Okta.BASICSMTPAUTH)
        indirect case oauth2ClientCredentials(Okta.OAUTH2CLIENTCREDENTIALS)
        indirect case oauth2JwtBearerGrant(Okta.OAUTH2JWTBEARERGRANT)
        case other(JSON)
    }
}

extension OktaContracts3.Api.V1.EmailServers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Test: Hashable, Sendable, JSON.Coded {
        @Named("fromAddress")
        public var fromAddress: String
        @Named("toAddress")
        public var toAddress: String

        public init(fromAddress: String, toAddress: String) {
            self.fromAddress = fromAddress
            self.toAddress = toAddress
        }
    }
}

extension OktaContracts3.Api.V1.EmailServers {
    public enum Reply {}
}

extension OktaContracts3.Api.V1.EmailServers.Reply {
    public enum GetEmailServerId: Hashable, Sendable, JSON.Coded {
        indirect case basicSmtpAuth(Okta.BASICSMTPAUTH)
        indirect case oauth2ClientCredentials(Okta.OAUTH2CLIENTCREDENTIALS)
        indirect case oauth2JwtBearerGrant(Okta.OAUTH2JWTBEARERGRANT)
        case other(JSON)
    }
}

extension OktaContracts3.Api.V1.EmailServers.Reply {
    public enum Update: Hashable, Sendable, JSON.Coded {
        indirect case basicSmtpAuth(Okta.BASICSMTPAUTH)
        indirect case oauth2ClientCredentials(Okta.OAUTH2CLIENTCREDENTIALS)
        indirect case oauth2JwtBearerGrant(Okta.OAUTH2JWTBEARERGRANT)
        case other(JSON)
    }
}

extension OktaContracts3.Api.V1.EmailServers.Request.CreateBody {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["authType"] == .string("OAUTH2_JWT_BEARER_GRANT") && json["signingAlgorithm"] == .string("RS256") {
                    return .oauth2JwtBearerGrantCreate(try Okta.OAUTH2JWTBEARERGRANTCREATE.coder.parse(json: json))
                }
                if json.isObject && json["authType"] == .string("OAUTH2_CLIENT_CREDENTIALS") { return .oauth2ClientCredentialsCreate(try Okta.OAUTH2CLIENTCREDENTIALSCREATE.coder.parse(json: json)) }
                if json.isObject && json["authType"] == .string("BASIC_SMTP_AUTH") { return .basicSmtpAuthCreate(try Okta.BASICSMTPAUTHCREATE.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .basicSmtpAuthCreate(let value): try Okta.BASICSMTPAUTHCREATE.coder.json(value)
                case .oauth2ClientCredentialsCreate(let value): try Okta.OAUTH2CLIENTCREDENTIALSCREATE.coder.json(value)
                case .oauth2JwtBearerGrantCreate(let value): try Okta.OAUTH2JWTBEARERGRANTCREATE.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts3.Api.V1.EmailServers.Reply.GetEmailServerId {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["authType"] == .string("BASIC_SMTP_AUTH") { return .basicSmtpAuth(try Okta.BASICSMTPAUTH.coder.parse(json: json)) }
                if json.isObject && json["authType"] == .string("OAUTH2_CLIENT_CREDENTIALS") { return .oauth2ClientCredentials(try Okta.OAUTH2CLIENTCREDENTIALS.coder.parse(json: json)) }
                if json.isObject && json["authType"] == .string("OAUTH2_JWT_BEARER_GRANT") { return .oauth2JwtBearerGrant(try Okta.OAUTH2JWTBEARERGRANT.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .basicSmtpAuth(let value): try Okta.BASICSMTPAUTH.coder.json(value)
                case .oauth2ClientCredentials(let value): try Okta.OAUTH2CLIENTCREDENTIALS.coder.json(value)
                case .oauth2JwtBearerGrant(let value): try Okta.OAUTH2JWTBEARERGRANT.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts3.Api.V1.EmailServers.Request.UpdateBody {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["authType"] == .string("BASIC_SMTP_AUTH") { return .basicSmtpAuth(try Okta.BASICSMTPAUTH.coder.parse(json: json)) }
                if json.isObject && json["authType"] == .string("OAUTH2_CLIENT_CREDENTIALS") { return .oauth2ClientCredentials(try Okta.OAUTH2CLIENTCREDENTIALS.coder.parse(json: json)) }
                if json.isObject && json["authType"] == .string("OAUTH2_JWT_BEARER_GRANT") { return .oauth2JwtBearerGrant(try Okta.OAUTH2JWTBEARERGRANT.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .basicSmtpAuth(let value): try Okta.BASICSMTPAUTH.coder.json(value)
                case .oauth2ClientCredentials(let value): try Okta.OAUTH2CLIENTCREDENTIALS.coder.json(value)
                case .oauth2JwtBearerGrant(let value): try Okta.OAUTH2JWTBEARERGRANT.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts3.Api.V1.EmailServers.Reply.Update {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["authType"] == .string("BASIC_SMTP_AUTH") { return .basicSmtpAuth(try Okta.BASICSMTPAUTH.coder.parse(json: json)) }
                if json.isObject && json["authType"] == .string("OAUTH2_CLIENT_CREDENTIALS") { return .oauth2ClientCredentials(try Okta.OAUTH2CLIENTCREDENTIALS.coder.parse(json: json)) }
                if json.isObject && json["authType"] == .string("OAUTH2_JWT_BEARER_GRANT") { return .oauth2JwtBearerGrant(try Okta.OAUTH2JWTBEARERGRANT.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .basicSmtpAuth(let value): try Okta.BASICSMTPAUTH.coder.json(value)
                case .oauth2ClientCredentials(let value): try Okta.OAUTH2CLIENTCREDENTIALS.coder.json(value)
                case .oauth2JwtBearerGrant(let value): try Okta.OAUTH2JWTBEARERGRANT.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
