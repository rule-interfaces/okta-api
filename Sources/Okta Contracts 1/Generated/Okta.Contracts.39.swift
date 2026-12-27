public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts1.Api.V1.Apps.Sso {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Saml: Saml.Interface, Sendable {
        public protocol Interface {
            var metadata: OktaContracts1.Api.V1.Apps.Sso.Saml.Metadata { get }
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Sso.Saml: HTTP.Interface {}
