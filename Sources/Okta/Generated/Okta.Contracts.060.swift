public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1.EventHooksStep.Lifecycle {
    public struct Verify: Sendable {
        package let contract: OktaContracts.API
        package let eventHookId: String
    }
}

extension Okta.Path.Api.V1.EventHooksStep.Lifecycle {
    public var verify: Okta.Path.Api.V1.EventHooksStep.Lifecycle.Verify { .init(contract: contract, eventHookId: eventHookId) }
}

extension Okta.Path.Api.V1.EventHooksStep.Lifecycle.Verify {
    public func callAsFunction() async throws(Okta.Failure) -> Okta.EventHook { try await self.contract.api.v1.eventHooks.lifecycle.verify(eventHookId: self.eventHookId) }
}
