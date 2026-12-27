public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts3.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dr: Dr.Interface, Sendable {
        public protocol Interface {
            var failback: OktaContracts3.Api.V1.Dr.Failback { get }
            var failover: OktaContracts3.Api.V1.Dr.Failover { get }
            var status: OktaContracts3.Api.V1.Dr.Status { get }
        }
    }
}

extension OktaContracts3.Api.V1.Dr: HTTP.Interface {}
