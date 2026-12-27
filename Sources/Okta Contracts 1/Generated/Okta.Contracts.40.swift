public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts1.Api.V1.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sso: Sso.Interface, Sendable {
        public protocol Interface {
            var saml: OktaContracts1.Api.V1.Apps.Sso.Saml { get }
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Sso: HTTP.Interface {}
