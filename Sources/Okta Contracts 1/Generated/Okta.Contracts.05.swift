public import Coder
import Coder_Macros
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types
public import Okta_Types_2

extension OktaContracts1.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiTokens: ApiTokens.Interface, Sendable {
        public protocol Interface {
            var current: OktaContracts1.Api.V1.ApiTokens.Current { get }
            func list() async throws(Okta.Failure) -> [Okta.ApiToken]
            func get(apiTokenId: String) async throws(Okta.Failure) -> Okta.ApiToken
            func replace(apiTokenId: String, _ request: OktaContracts1.Api.V1.ApiTokens.Request.Replace) async throws(Okta.Failure) -> Okta.ApiToken
            func delete(apiTokenId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts1.Api.V1.ApiTokens: HTTP.Interface {}

extension OktaContracts1.Api.V1.ApiTokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/api-tokens"
    }
}

extension OktaContracts1.Api.V1.ApiTokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/api-tokens"
        \.apiTokenId
    }
}

extension OktaContracts1.Api.V1.ApiTokens.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/api-tokens"
        \.apiTokenId
        HTTP.Body.json(OktaContracts1.Api.V1.ApiTokens.Request.Replace.self)
    }
}

extension OktaContracts1.Api.V1.ApiTokens.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("api/v1/api-tokens/current")
        "api/v1/api-tokens"
        \.apiTokenId
    }
}

extension OktaContracts1.Api.V1.ApiTokens {
    public enum Request {}
}

extension OktaContracts1.Api.V1.ApiTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("clientName")
        public var clientName: String?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var network: OktaContracts1.Api.V1.ApiTokens.Request.Replace.Network?
        @Named("userId")
        public var userId: String?

        public init(
            clientName: String? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            network: OktaContracts1.Api.V1.ApiTokens.Request.Replace.Network? = nil,
            userId: String? = nil
        ) {
            self.clientName = clientName
            self.created = created
            self.name = name
            self.network = network
            self.userId = userId
        }
    }
}

extension OktaContracts1.Api.V1.ApiTokens.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Network: Hashable, Sendable, JSON.Coded {
        public var connection: String?
        public var include: [String]?
        public var exclude: [String]?

        public init(connection: String? = nil, include: [String]? = nil, exclude: [String]? = nil) {
            self.connection = connection
            self.include = include
            self.exclude = exclude
        }
    }
}
