public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts4.Api.V1.Org {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Factors: Factors.Interface, Sendable {
        public protocol Interface {
            var yubikeyToken: OktaContracts4.Api.V1.Org.Factors.YubikeyToken { get }
        }
    }
}

extension OktaContracts4.Api.V1.Org.Factors: HTTP.Interface {}
