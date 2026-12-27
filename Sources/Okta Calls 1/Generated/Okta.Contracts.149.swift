public import Okta_Types

extension Okta.Path.Api.V1.Org.Email {
    public struct Bounces: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Org.Email {
    public var bounces: Okta.Path.Api.V1.Org.Email.Bounces { .init(contract: contract) }
}
