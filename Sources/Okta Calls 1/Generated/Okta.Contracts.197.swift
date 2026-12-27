public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct Templates: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var templates: Okta.Path.Api.V1.Templates { .init(contract: contract) }
}
