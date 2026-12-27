public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts4.Api.V1.Idps.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credentials: Credentials.Interface, Sendable {
        public protocol Interface {
            var tokens: OktaContracts4.Api.V1.Idps.Users.Credentials.Tokens { get }
        }
    }
}

extension OktaContracts4.Api.V1.Idps.Users.Credentials: HTTP.Interface {}
