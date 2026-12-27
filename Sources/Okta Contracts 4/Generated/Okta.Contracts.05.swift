public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts4.Api.V1.Idps.Credentials.Csrs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lifecycle: Lifecycle.Interface, Sendable {
        public protocol Interface {
            var publish: OktaContracts4.Api.V1.Idps.Credentials.Csrs.Lifecycle.Publish { get }
        }
    }
}

extension OktaContracts4.Api.V1.Idps.Credentials.Csrs.Lifecycle: HTTP.Interface {}
