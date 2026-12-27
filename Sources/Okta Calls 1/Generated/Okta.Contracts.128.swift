public import Okta_Types

extension Okta.Path.Api.V1.Meta {
    public struct Schemas: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Meta {
    public var schemas: Okta.Path.Api.V1.Meta.Schemas { .init(contract: contract) }
}
