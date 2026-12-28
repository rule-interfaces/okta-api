import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension OktaContracts5.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var authenticatorEnrollments: OktaContracts5.Api.V1.Users.AuthenticatorEnrollments { get }
            var classification: OktaContracts5.Api.V1.Users.Classification { get }
            var clients: OktaContracts5.Api.V1.Users.Clients { get }
            var credentials: OktaContracts5.Api.V1.Users.Credentials { get }
            var devices: OktaContracts5.Api.V1.Users.Devices { get }
            var factors: OktaContracts5.Api.V1.Users.Factors { get }
            var grants: OktaContracts5.Api.V1.Users.Grants { get }
            var risk: OktaContracts5.Api.V1.Users.Risk { get }
            var roles: OktaContracts5.Api.V1.Users.Roles { get }
            var sessions: OktaContracts5.Api.V1.Users.Sessions { get }
            var subscriptions: OktaContracts5.Api.V1.Users.Subscriptions { get }
            var appLinks: OktaContracts5.Api.V1.Users.AppLinks { get }
            var blocks: OktaContracts5.Api.V1.Users.Blocks { get }
            var groups: OktaContracts5.Api.V1.Users.Groups { get }
            var idps: OktaContracts5.Api.V1.Users.Idps { get }
            var lifecycle: OktaContracts5.Api.V1.Users.Lifecycle { get }
            var linkedObjects: OktaContracts5.Api.V1.Users.LinkedObjects { get }
            func list(_ query: OktaContracts5.Api.V1.Users.Request.ListQuery) async throws(Okta.Failure) -> [Okta.User]
            func create(_ query: OktaContracts5.Api.V1.Users.Request.CreateQuery, _ request: OktaContracts5.Api.V1.Users.Request.Create) async throws(Okta.Failure) -> Okta.User
            func get(
                userId: String,
                _ query: OktaContracts5.Api.V1.Users.Request.GetQuery
            ) async throws(Okta.Failure) -> HTTP.Reply.Message<OktaContracts5.Api.V1.Users.Reply.GetHeaders, Okta.UserGetSingleton>
            func update(
                userId: String,
                _ query: OktaContracts5.Api.V1.Users.Request.UpdateQuery,
                _ headers: OktaContracts5.Api.V1.Users.Request.UpdateHeaders,
                _ request: OktaContracts5.Api.V1.Users.Request.Update
            ) async throws(Okta.Failure) -> Okta.User
            func replace(
                userId: String,
                _ query: OktaContracts5.Api.V1.Users.Request.ReplaceQuery,
                _ headers: OktaContracts5.Api.V1.Users.Request.ReplaceHeaders,
                _ request: OktaContracts5.Api.V1.Users.Request.Replace
            ) async throws(Okta.Failure) -> Okta.User
            func delete(userId: String, _ query: OktaContracts5.Api.V1.Users.Request.DeleteQuery, _ headers: OktaContracts5.Api.V1.Users.Request.DeleteHeaders) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts5.Api.V1.Users: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/users"
        HTTP.Query.form(OktaContracts5.Api.V1.Users.Request.ListQuery.self)
    }
}

extension OktaContracts5.Api.V1.Users.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/users"
        HTTP.Query.form(OktaContracts5.Api.V1.Users.Request.CreateQuery.self)
        HTTP.Body.json(OktaContracts5.Api.V1.Users.Request.Create.self)
    }
}

extension OktaContracts5.Api.V1.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/users"
        \.userId
        HTTP.Query.form(OktaContracts5.Api.V1.Users.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, OktaContracts5.Api.V1.Users.Reply.GetHeaders>, HTTP.Reply.JSON<Okta.UserGetSingleton.Codec>>, Okta.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(OktaContracts5.Api.V1.Users.Reply.GetHeaders.self), HTTP.Reply.JSON(Okta.UserGetSingleton.coder)), or: Okta.Failure.refusal)
    }
}

extension OktaContracts5.Api.V1.Users.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/users"
        \.userId
        HTTP.Query.form(OktaContracts5.Api.V1.Users.Request.UpdateQuery.self)
        HTTP.Header.record(OktaContracts5.Api.V1.Users.Request.UpdateHeaders.self)
        HTTP.Body.json(OktaContracts5.Api.V1.Users.Request.Update.self)
    }
}

extension OktaContracts5.Api.V1.Users.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/users"
        \.userId
        HTTP.Query.form(OktaContracts5.Api.V1.Users.Request.ReplaceQuery.self)
        HTTP.Header.record(OktaContracts5.Api.V1.Users.Request.ReplaceHeaders.self)
        HTTP.Body.json(OktaContracts5.Api.V1.Users.Request.Replace.self)
    }
}

extension OktaContracts5.Api.V1.Users.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/users"
        \.userId
        HTTP.Query.form(OktaContracts5.Api.V1.Users.Request.DeleteQuery.self)
        HTTP.Header.record(OktaContracts5.Api.V1.Users.Request.DeleteHeaders.self)
    }
}

extension OktaContracts5.Api.V1.Users {
    public enum Request {}
}

extension OktaContracts5.Api.V1.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var search: String?
        public var filter: String?
        public var q: String?
        public var after: String?
        public var limit: Int32?
        @Named("sortBy")
        public var sortBy: String?
        @Named("sortOrder")
        public var sortOrder: String?
        public var fields: String?
        public var expand: String?

        public init(
            search: String? = nil,
            filter: String? = nil,
            q: String? = nil,
            after: String? = nil,
            limit: Int32? = nil,
            sortBy: String? = nil,
            sortOrder: String? = nil,
            fields: String? = nil,
            expand: String? = nil
        ) {
            self.search = search
            self.filter = filter
            self.q = q
            self.after = after
            self.limit = limit
            self.sortBy = sortBy
            self.sortOrder = sortOrder
            self.fields = fields
            self.expand = expand
        }
    }
}

extension OktaContracts5.Api.V1.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var activate: Bool?
        public var provider: Bool?
        @Named("nextLogin")
        public var nextLogin: String?

        public init(activate: Bool? = nil, provider: Bool? = nil, nextLogin: String? = nil) {
            self.activate = activate
            self.provider = provider
            self.nextLogin = nextLogin
        }
    }
}

extension OktaContracts5.Api.V1.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var profile: Okta.UserProfile
        public var credentials: Okta.UserCredentialsWritable?
        @Named("groupIds")
        public var groupIds: [String]?
        @Named("realmId")
        public var realmId: String?
        public var type: OktaContracts5.Api.V1.Users.Request.Create.TypeValue?

        @inline(never)
        public init(
            profile: Okta.UserProfile,
            credentials: Okta.UserCredentialsWritable? = nil,
            groupIds: [String]? = nil,
            realmId: String? = nil,
            type: OktaContracts5.Api.V1.Users.Request.Create.TypeValue? = nil
        ) {
            self.profile = profile
            self.credentials = credentials
            self.groupIds = groupIds
            self.realmId = realmId
            self.type = type
        }
    }
}

extension OktaContracts5.Api.V1.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension OktaContracts5.Api.V1.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var strict: Bool?

        public init(strict: Bool? = nil) {
            self.strict = strict
        }
    }
}

extension OktaContracts5.Api.V1.Users.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension OktaContracts5.Api.V1.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var credentials: Okta.UserCredentials?
        public var profile: Okta.UserProfile?
        @Named("realmId")
        public var realmId: String?
        public var type: OktaContracts5.Api.V1.Users.Request.Update.TypeValue?

        @inline(never)
        public init(credentials: Okta.UserCredentials? = nil, profile: Okta.UserProfile? = nil, realmId: String? = nil, type: OktaContracts5.Api.V1.Users.Request.Update.TypeValue? = nil) {
            self.credentials = credentials
            self.profile = profile
            self.realmId = realmId
            self.type = type
        }
    }
}

extension OktaContracts5.Api.V1.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var strict: Bool?

        public init(strict: Bool? = nil) {
            self.strict = strict
        }
    }
}

extension OktaContracts5.Api.V1.Users.Request {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension OktaContracts5.Api.V1.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var credentials: Okta.UserCredentials?
        public var profile: Okta.UserProfile?
        @Named("realmId")
        public var realmId: String?
        public var type: OktaContracts5.Api.V1.Users.Request.Replace.TypeValue?

        @inline(never)
        public init(credentials: Okta.UserCredentials? = nil, profile: Okta.UserProfile? = nil, realmId: String? = nil, type: OktaContracts5.Api.V1.Users.Request.Replace.TypeValue? = nil) {
            self.credentials = credentials
            self.profile = profile
            self.realmId = realmId
            self.type = type
        }
    }
}

extension OktaContracts5.Api.V1.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("sendEmail")
        public var sendEmail: Bool?

        public init(sendEmail: Bool? = nil) {
            self.sendEmail = sendEmail
        }
    }
}

extension OktaContracts5.Api.V1.Users.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var prefer: String?

        public init(prefer: String? = nil) {
            self.prefer = prefer
        }
    }
}

extension OktaContracts5.Api.V1.Users {
    public enum Reply {}
}

extension OktaContracts5.Api.V1.Users.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var etag: String?

        public init(etag: String? = nil) {
            self.etag = etag
        }
    }
}

extension OktaContracts5.Api.V1.Users.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeValue: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension OktaContracts5.Api.V1.Users.Reply.GetHeaders {
    public static var names: [String] { ["Etag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(etag: values.etag)
    }

    public var values: Values { .init(etag: etag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OktaContracts5.Api.V1.Users.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Etag")
        public var etag: String?

        public init(etag: String? = nil) {
            self.etag = etag
        }
    }
}

extension OktaContracts5.Api.V1.Users.Request.UpdateHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OktaContracts5.Api.V1.Users.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension OktaContracts5.Api.V1.Users.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeValue: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension OktaContracts5.Api.V1.Users.Request.ReplaceHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OktaContracts5.Api.V1.Users.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension OktaContracts5.Api.V1.Users.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeValue: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension OktaContracts5.Api.V1.Users.Request.DeleteHeaders {
    public static var names: [String] { ["Prefer"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(prefer: values.prefer)
    }

    public var values: Values { .init(prefer: prefer) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OktaContracts5.Api.V1.Users.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Prefer")
        public var prefer: String?

        public init(prefer: String? = nil) {
            self.prefer = prefer
        }
    }
}
