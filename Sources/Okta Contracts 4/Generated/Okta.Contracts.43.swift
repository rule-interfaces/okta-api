public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts4.Api.V1.Org.Factors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct YubikeyToken: YubikeyToken.Interface, Sendable {
        public protocol Interface {
            var tokens: OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens { get }
        }
    }
}

extension OktaContracts4.Api.V1.Org.Factors.YubikeyToken: HTTP.Interface {}
