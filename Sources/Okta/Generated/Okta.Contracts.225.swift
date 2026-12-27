public import Okta_Calls_1

extension Okta.Path.Integrations {
    public struct Api: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Integrations {
    public var api: Okta.Path.Integrations.Api { .init(contract: contract) }
}
