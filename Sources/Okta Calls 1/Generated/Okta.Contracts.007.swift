public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WellKnown: WellKnown.Interface, Sendable {
        public protocol Interface {
            var appAuthenticatorConfiguration: OktaContracts.API.WellKnown.AppAuthenticatorConfiguration { get }
            var appleAppSiteAssociation: OktaContracts.API.WellKnown.AppleAppSiteAssociation { get }
            var assetlinksJson: OktaContracts.API.WellKnown.AssetlinksJson { get }
            var oktaOrganization: OktaContracts.API.WellKnown.OktaOrganization { get }
            var ssfConfiguration: OktaContracts.API.WellKnown.SsfConfiguration { get }
            var webauthn: OktaContracts.API.WellKnown.Webauthn { get }
        }
    }
}

extension OktaContracts.API.WellKnown: HTTP.Interface {}
