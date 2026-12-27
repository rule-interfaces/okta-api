public import Okta_Types

extension Okta.Path.Api.V1.AppsStep.Sso {
    public struct Saml: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep.Sso {
    public var saml: Okta.Path.Api.V1.AppsStep.Sso.Saml { .init(contract: contract, appId: appId) }
}
