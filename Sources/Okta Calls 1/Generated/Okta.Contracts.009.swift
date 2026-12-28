public import HTTP
public import HTTP_Router_Interface
public import Interface
import Okta_Contracts_1
import Okta_Contracts_2
import Okta_Contracts_3
import Okta_Contracts_4
import Okta_Contracts_5
import Okta_Contracts_6

extension OktaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Api: Api.Interface, Sendable {
        public protocol Interface {
            var v1: OktaContracts.API.Api.V1 { get }
        }
    }
}

extension OktaContracts.API.Api: HTTP.Interface {}
