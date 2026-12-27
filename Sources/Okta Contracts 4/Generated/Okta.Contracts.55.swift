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
    public struct OktaCommunication: OktaCommunication.Interface, Sendable {
        public protocol Interface {
            var optIn: OktaContracts4.Api.V1.Org.Privacy.OktaCommunication.OptIn { get }
            var optOut: OktaContracts4.Api.V1.Org.Privacy.OktaCommunication.OptOut { get }
            func get() async throws(Okta.Failure) -> Okta.OrgOktaCommunicationSetting
        }
    }
}

extension OktaContracts4.Api.V1.Org.Privacy.OktaCommunication: HTTP.Interface {}

extension OktaContracts4.Api.V1.Org.Privacy.OktaCommunication.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/org/privacy/oktaCommunication"
    }
}
