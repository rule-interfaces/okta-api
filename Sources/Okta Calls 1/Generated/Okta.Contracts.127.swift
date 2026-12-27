public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct Meta: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var meta: Okta.Path.Api.V1.Meta { .init(contract: contract) }
}
