public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts1.Api.V1.Apps.Credentials.Csrs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lifecycle: Lifecycle.Interface, Sendable {
        public protocol Interface {
            var publish: OktaContracts1.Api.V1.Apps.Credentials.Csrs.Lifecycle.Publish { get }
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Csrs.Lifecycle: HTTP.Interface {}
