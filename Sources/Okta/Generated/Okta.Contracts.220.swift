public import Okta_Calls_1

extension Okta.Path.AttackProtection {
    public struct Api: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.AttackProtection {
    public var api: Okta.Path.AttackProtection.Api { .init(contract: contract) }
}
