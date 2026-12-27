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
    public struct AutoAssignAdminAppSetting: AutoAssignAdminAppSetting.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Okta.Failure) -> Okta.AutoAssignAdminAppSetting
            func create(_ request: OktaContracts4.Api.V1.Org.Settings.AutoAssignAdminAppSetting.Request.Create) async throws(Okta.Failure) -> Okta.AutoAssignAdminAppSetting
        }
    }
}

extension OktaContracts4.Api.V1.Org.Settings.AutoAssignAdminAppSetting: HTTP.Interface {}

extension OktaContracts4.Api.V1.Org.Settings.AutoAssignAdminAppSetting.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/org/settings/autoAssignAdminAppSetting"
    }
}

extension OktaContracts4.Api.V1.Org.Settings.AutoAssignAdminAppSetting.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/org/settings/autoAssignAdminAppSetting"
        HTTP.Body.json(OktaContracts4.Api.V1.Org.Settings.AutoAssignAdminAppSetting.Request.Create.self)
    }
}

extension OktaContracts4.Api.V1.Org.Settings.AutoAssignAdminAppSetting {
    public enum Request {}
}

extension OktaContracts4.Api.V1.Org.Settings.AutoAssignAdminAppSetting.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("autoAssignAdminAppSetting")
        public var autoAssignAdminAppSetting: Bool?

        public init(autoAssignAdminAppSetting: Bool? = nil) {
            self.autoAssignAdminAppSetting = autoAssignAdminAppSetting
        }
    }
}
