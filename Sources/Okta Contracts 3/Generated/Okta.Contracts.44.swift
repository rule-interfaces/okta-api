public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1

extension OktaContracts3.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HookKeys: HookKeys.Interface, Sendable {
        public protocol Interface {
            var `public`: OktaContracts3.Api.V1.HookKeys.Public { get }
            func list() async throws(Okta.Failure) -> [Okta.HookKey]
            func create(_ request: OktaContracts3.Api.V1.HookKeys.Request.Create) async throws(Okta.Failure) -> Okta.DetailedHookKeyInstance
            func get(id: String) async throws(Okta.Failure) -> Okta.HookKey
            func replace(id: String, _ request: OktaContracts3.Api.V1.HookKeys.Request.Replace) async throws(Okta.Failure) -> Okta.DetailedHookKeyInstance
            func delete(id: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts3.Api.V1.HookKeys: HTTP.Interface {}

extension OktaContracts3.Api.V1.HookKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/hook-keys"
    }
}

extension OktaContracts3.Api.V1.HookKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/hook-keys"
        HTTP.Body.json(OktaContracts3.Api.V1.HookKeys.Request.Create.self)
    }
}

extension OktaContracts3.Api.V1.HookKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/hook-keys"
        \.id
    }
}

extension OktaContracts3.Api.V1.HookKeys.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/hook-keys"
        \.id
        HTTP.Body.json(OktaContracts3.Api.V1.HookKeys.Request.Replace.self)
    }
}

extension OktaContracts3.Api.V1.HookKeys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/hook-keys"
        \.id
    }
}

extension OktaContracts3.Api.V1.HookKeys {
    public enum Request {}
}

extension OktaContracts3.Api.V1.HookKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension OktaContracts3.Api.V1.HookKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}
