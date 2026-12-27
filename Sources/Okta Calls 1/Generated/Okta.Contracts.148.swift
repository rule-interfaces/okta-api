public import Okta_Types

extension Okta.Path.Api.V1.Org {
    public struct Email: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Org {
    public var email: Okta.Path.Api.V1.Org.Email { .init(contract: contract) }
}
