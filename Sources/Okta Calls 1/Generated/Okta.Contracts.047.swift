public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts.API.WebauthnRegistration.Api {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var activate: OktaContracts.API.WebauthnRegistration.Api.V1.Activate { get }
            var enroll: OktaContracts.API.WebauthnRegistration.Api.V1.Enroll { get }
            var initiateFulfillmentRequest: OktaContracts.API.WebauthnRegistration.Api.V1.InitiateFulfillmentRequest { get }
            var sendPin: OktaContracts.API.WebauthnRegistration.Api.V1.SendPin { get }
            var users: OktaContracts.API.WebauthnRegistration.Api.V1.Users { get }
        }
    }
}

extension OktaContracts.API.WebauthnRegistration.Api.V1: HTTP.Interface {}
