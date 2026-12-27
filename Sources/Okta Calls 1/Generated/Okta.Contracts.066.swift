public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct BotProtection: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var botProtection: Okta.Path.Api.V1.BotProtection { .init(contract: contract) }
}
