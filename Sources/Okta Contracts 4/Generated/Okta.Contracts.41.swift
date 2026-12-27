public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts4.Api.V1.Org {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Email: Email.Interface, Sendable {
        public protocol Interface {
            var bounces: OktaContracts4.Api.V1.Org.Email.Bounces { get }
        }
    }
}

extension OktaContracts4.Api.V1.Org.Email: HTTP.Interface {}
