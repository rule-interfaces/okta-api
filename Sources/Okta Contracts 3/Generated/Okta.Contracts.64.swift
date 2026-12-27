public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts3.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IdentitySources: IdentitySources.Interface, Sendable {
        public protocol Interface {
            var groups: OktaContracts3.Api.V1.IdentitySources.Groups { get }
            var sessions: OktaContracts3.Api.V1.IdentitySources.Sessions { get }
            var users: OktaContracts3.Api.V1.IdentitySources.Users { get }
        }
    }
}

extension OktaContracts3.Api.V1.IdentitySources: HTTP.Interface {}
