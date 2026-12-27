public import Okta_Types

extension Okta.Path.Api.V1.Org {
    public struct Settings: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Org {
    public var settings: Okta.Path.Api.V1.Org.Settings { .init(contract: contract) }
}
