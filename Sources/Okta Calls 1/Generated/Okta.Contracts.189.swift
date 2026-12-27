public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct Roles: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var roles: Okta.Path.Api.V1.Roles { .init(contract: contract) }
}
