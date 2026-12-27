public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct IdentitySources: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var identitySources: Okta.Path.Api.V1.IdentitySources { .init(contract: contract) }
}
