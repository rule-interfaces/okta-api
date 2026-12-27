public import Okta_Types

extension Okta.Path.Api.V1.Org {
    public struct Privacy: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Org {
    public var privacy: Okta.Path.Api.V1.Org.Privacy { .init(contract: contract) }
}
