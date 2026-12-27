public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AttackProtection: AttackProtection.Interface, Sendable {
        public protocol Interface {
            var api: OktaContracts.API.AttackProtection.Api { get }
        }
    }
}

extension OktaContracts.API.AttackProtection: HTTP.Interface {}
