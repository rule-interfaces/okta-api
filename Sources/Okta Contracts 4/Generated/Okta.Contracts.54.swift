public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts4.Api.V1.Org.Privacy.OktaCommunication {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OptOut: OptOut.Interface, Sendable {
        public protocol Interface {
            func callAsFunction() async throws(Okta.Failure) -> Okta.OrgOktaCommunicationSetting
        }
    }
}

extension OktaContracts4.Api.V1.Org.Privacy.OktaCommunication.OptOut: HTTP.Interface {}

extension OktaContracts4.Api.V1.Org.Privacy.OktaCommunication.OptOut.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/org/privacy/oktaCommunication/optOut"
    }
}
