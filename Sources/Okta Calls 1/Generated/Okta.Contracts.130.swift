public import Okta_Types

extension Okta.Path.Api.V1.Meta.Schemas {
    public struct Group: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Meta.Schemas {
    public var group: Okta.Path.Api.V1.Meta.Schemas.Group { .init(contract: contract) }
}
