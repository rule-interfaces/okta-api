public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct AppInstances: Sendable {
        package let contract: OktaContracts.API
        package let appName: String
        package let appId: String
    }
}

extension Okta.Path.Api.V1 {
    public func appInstances(_ appName: String, _ appId: String) -> Okta.Path.Api.V1.AppInstances { .init(contract: contract, appName: appName, appId: appId) }
}
