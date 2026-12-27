public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts4.Api.V1.Org.Privacy {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OktaSupport: OktaSupport.Interface, Sendable {
        public protocol Interface {
            var casesValue: OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue { get }
            var extend: OktaContracts4.Api.V1.Org.Privacy.OktaSupport.Extend { get }
            var grant: OktaContracts4.Api.V1.Org.Privacy.OktaSupport.Grant { get }
            var revoke: OktaContracts4.Api.V1.Org.Privacy.OktaSupport.Revoke { get }
            func get() async throws(Okta.Failure) -> Okta.OrgOktaSupportSettingsObj
        }
    }
}

extension OktaContracts4.Api.V1.Org.Privacy.OktaSupport: HTTP.Interface {}

extension OktaContracts4.Api.V1.Org.Privacy.OktaSupport.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/org/privacy/oktaSupport"
    }
}
