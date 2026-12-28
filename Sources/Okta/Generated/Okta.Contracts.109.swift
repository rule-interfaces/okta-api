public import Okta_Calls_1

extension Okta.Path.Api.V1.InlineHooksStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let inlineHookId: String
    }
}

extension Okta.Path.Api.V1.InlineHooksStep {
    public var lifecycle: Okta.Path.Api.V1.InlineHooksStep.Lifecycle { .init(contract: contract, inlineHookId: inlineHookId) }
}
