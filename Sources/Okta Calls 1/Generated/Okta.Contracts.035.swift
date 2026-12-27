public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts.API.PrivilegedAccess {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Api: Api.Interface, Sendable {
        public protocol Interface {
            var v1: OktaContracts.API.PrivilegedAccess.Api.V1 { get }
        }
    }
}

extension OktaContracts.API.PrivilegedAccess.Api: HTTP.Interface {}
