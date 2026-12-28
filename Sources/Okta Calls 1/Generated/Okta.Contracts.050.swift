public import HTTP
public import HTTP_Router_Interface
public import Interface
import Okta_Contracts_1
import Okta_Contracts_2
import Okta_Contracts_3
import Okta_Contracts_4
import Okta_Contracts_5
import Okta_Contracts_6

extension OktaContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var wellKnown: OktaContracts.API.WellKnown { get }
            var api: OktaContracts.API.Api { get }
            var attackProtection: OktaContracts.API.AttackProtection { get }
            var integrations: OktaContracts.API.Integrations { get }
            var oauth2: OktaContracts.API.Oauth2 { get }
            var privilegedAccess: OktaContracts.API.PrivilegedAccess { get }
            var security: OktaContracts.API.Security { get }
            var webauthnRegistration: OktaContracts.API.WebauthnRegistration { get }
        }
    }
}

extension OktaContracts.API: HTTP.Interface {}
