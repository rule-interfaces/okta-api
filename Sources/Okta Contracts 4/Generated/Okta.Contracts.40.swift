public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts4.Api.V1.Org.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bounces: Bounces.Interface, Sendable {
        public protocol Interface {
            var removeList: OktaContracts4.Api.V1.Org.Email.Bounces.RemoveList { get }
        }
    }
}

extension OktaContracts4.Api.V1.Org.Email.Bounces: HTTP.Interface {}
