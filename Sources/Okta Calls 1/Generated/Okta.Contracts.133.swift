public import Okta_Types

extension Okta.Path.Api.V1.Meta.Schemas {
    public struct User: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Meta.Schemas {
    public var user: Okta.Path.Api.V1.Meta.Schemas.User { .init(contract: contract) }
}
