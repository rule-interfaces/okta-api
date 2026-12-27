public import Okta_Types

extension Okta.Path.Api.V1.HookKeys {
    public struct Public: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.HookKeys {
    public var `public`: Okta.Path.Api.V1.HookKeys.Public { .init(contract: contract) }
}
