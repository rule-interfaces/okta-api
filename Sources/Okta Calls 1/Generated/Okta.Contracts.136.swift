public import Okta_Types

extension Okta.Path.Api.V1.Meta.Schemas {
    public struct AppsStep: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.Meta.Schemas {
    public func apps(_ appId: String) -> Okta.Path.Api.V1.Meta.Schemas.AppsStep { .init(contract: contract, appId: appId) }
}
