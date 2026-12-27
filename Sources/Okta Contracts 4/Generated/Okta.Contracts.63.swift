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

extension OktaContracts4.Api.V1.Org.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClientPrivilegesSetting: ClientPrivilegesSetting.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Okta.Failure) -> Okta.ClientPrivilegesSetting
            func replace(_ request: OktaContracts4.Api.V1.Org.Settings.ClientPrivilegesSetting.Request.Replace) async throws(Okta.Failure) -> Okta.ClientPrivilegesSetting
        }
    }
}

extension OktaContracts4.Api.V1.Org.Settings.ClientPrivilegesSetting: HTTP.Interface {}

extension OktaContracts4.Api.V1.Org.Settings.ClientPrivilegesSetting.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/org/settings/clientPrivilegesSetting"
    }
}

extension OktaContracts4.Api.V1.Org.Settings.ClientPrivilegesSetting.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/org/settings/clientPrivilegesSetting"
        HTTP.Body.json(OktaContracts4.Api.V1.Org.Settings.ClientPrivilegesSetting.Request.Replace.self)
    }
}

extension OktaContracts4.Api.V1.Org.Settings.ClientPrivilegesSetting {
    public enum Request {}
}

extension OktaContracts4.Api.V1.Org.Settings.ClientPrivilegesSetting.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("clientPrivilegesSetting")
        public var clientPrivilegesSetting: Bool?

        public init(clientPrivilegesSetting: Bool? = nil) {
            self.clientPrivilegesSetting = clientPrivilegesSetting
        }
    }
}
