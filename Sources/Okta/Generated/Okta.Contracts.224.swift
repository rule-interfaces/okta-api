public import Okta_Calls_1

extension Okta.Path {
    public struct Integrations: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path {
    public var integrations: Okta.Path.Integrations { .init(contract: contract) }
}
