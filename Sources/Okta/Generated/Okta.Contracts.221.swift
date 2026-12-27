public import Okta_Calls_1

extension Okta.Path.AttackProtection.Api {
    public struct V1: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.AttackProtection.Api {
    public var v1: Okta.Path.AttackProtection.Api.V1 { .init(contract: contract) }
}
