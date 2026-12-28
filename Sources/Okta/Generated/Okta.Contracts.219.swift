public import Okta_Calls_1

extension Okta.Path {
    public struct AttackProtection: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path {
    public var attackProtection: Okta.Path.AttackProtection { .init(contract: contract) }
}
