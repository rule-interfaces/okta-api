public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts.API.AttackProtection.Api {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var authenticatorSettings: OktaContracts.API.AttackProtection.Api.V1.AuthenticatorSettings { get }
            var userLockoutSettings: OktaContracts.API.AttackProtection.Api.V1.UserLockoutSettings { get }
        }
    }
}

extension OktaContracts.API.AttackProtection.Api.V1: HTTP.Interface {}
