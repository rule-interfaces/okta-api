public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts5.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Threats: Threats.Interface, Sendable {
        public protocol Interface {
            var configuration: OktaContracts5.Api.V1.Threats.Configuration { get }
        }
    }
}

extension OktaContracts5.Api.V1.Threats: HTTP.Interface {}
