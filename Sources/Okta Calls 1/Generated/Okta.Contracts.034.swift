public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts.API.PrivilegedAccess.Api {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var oktaServiceAccounts: OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts { get }
            var serviceAccounts: OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts { get }
        }
    }
}

extension OktaContracts.API.PrivilegedAccess.Api.V1: HTTP.Interface {}
