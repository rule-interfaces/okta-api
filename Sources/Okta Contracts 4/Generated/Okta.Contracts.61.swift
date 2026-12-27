public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts4.Api.V1.Org {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Privacy: Privacy.Interface, Sendable {
        public protocol Interface {
            var aerial: OktaContracts4.Api.V1.Org.Privacy.Aerial { get }
            var oktaCommunication: OktaContracts4.Api.V1.Org.Privacy.OktaCommunication { get }
            var oktaSupport: OktaContracts4.Api.V1.Org.Privacy.OktaSupport { get }
        }
    }
}

extension OktaContracts4.Api.V1.Org.Privacy: HTTP.Interface {}
