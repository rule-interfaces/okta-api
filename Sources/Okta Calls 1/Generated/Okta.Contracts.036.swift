public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PrivilegedAccess: PrivilegedAccess.Interface, Sendable {
        public protocol Interface {
            var api: OktaContracts.API.PrivilegedAccess.Api { get }
        }
    }
}

extension OktaContracts.API.PrivilegedAccess: HTTP.Interface {}
