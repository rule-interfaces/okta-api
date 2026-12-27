public import Okta_Types

extension Okta.Path.Api.V1.Meta {
    public struct Types: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Meta {
    public var types: Okta.Path.Api.V1.Meta.Types { .init(contract: contract) }
}
