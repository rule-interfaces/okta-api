public import Okta_Types

extension Okta.Path.Api.V1.AppInstances {
    public struct Oauth2: Sendable {
        package let contract: OktaContracts.API
        package let appName: String
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppInstances {
    public var oauth2: Okta.Path.Api.V1.AppInstances.Oauth2 { .init(contract: contract, appName: appName, appId: appId) }
}
