public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts5.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ssf: Ssf.Interface, Sendable {
        public protocol Interface {
            var stream: OktaContracts5.Api.V1.Ssf.Stream { get }
        }
    }
}

extension OktaContracts5.Api.V1.Ssf: HTTP.Interface {}
