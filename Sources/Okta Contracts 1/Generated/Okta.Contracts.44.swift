public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts1.Api.V1.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth2: Oauth2.Interface, Sendable {
        public protocol Interface {
            var callback: OktaContracts1.Api.V1.Apps.Oauth2.Callback { get }
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Oauth2: HTTP.Interface {}
