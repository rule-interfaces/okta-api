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

extension OktaContracts4.Api.V1.Org.OrgSettings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ThirdPartyAdminSetting: ThirdPartyAdminSetting.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Okta.Failure) -> Okta.ThirdPartyAdminSetting
            func create(_ request: OktaContracts4.Api.V1.Org.OrgSettings.ThirdPartyAdminSetting.Request.Create) async throws(Okta.Failure) -> Okta.ThirdPartyAdminSetting
        }
    }
}

extension OktaContracts4.Api.V1.Org.OrgSettings.ThirdPartyAdminSetting: HTTP.Interface {}

extension OktaContracts4.Api.V1.Org.OrgSettings.ThirdPartyAdminSetting.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/org/orgSettings/thirdPartyAdminSetting"
    }
}

extension OktaContracts4.Api.V1.Org.OrgSettings.ThirdPartyAdminSetting.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/org/orgSettings/thirdPartyAdminSetting"
        HTTP.Body.json(OktaContracts4.Api.V1.Org.OrgSettings.ThirdPartyAdminSetting.Request.Create.self)
    }
}

extension OktaContracts4.Api.V1.Org.OrgSettings.ThirdPartyAdminSetting {
    public enum Request {}
}

extension OktaContracts4.Api.V1.Org.OrgSettings.ThirdPartyAdminSetting.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("thirdPartyAdmin")
        public var thirdPartyAdmin: Bool?

        public init(thirdPartyAdmin: Bool? = nil) {
            self.thirdPartyAdmin = thirdPartyAdmin
        }
    }
}
