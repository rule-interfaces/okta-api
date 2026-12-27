public import Okta_Calls_1

extension Okta.Path.Api.V1.EventHooksStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let eventHookId: String
    }
}

extension Okta.Path.Api.V1.EventHooksStep {
    public var lifecycle: Okta.Path.Api.V1.EventHooksStep.Lifecycle { .init(contract: contract, eventHookId: eventHookId) }
}
