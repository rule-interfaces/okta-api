public import Okta_Calls_1
import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1.InlineHooksStep.Lifecycle {
    public struct Deactivate: Sendable {
        package let contract: OktaContracts.API
        package let inlineHookId: String
    }
}

extension Okta.Path.Api.V1.InlineHooksStep.Lifecycle {
    public var deactivate: Okta.Path.Api.V1.InlineHooksStep.Lifecycle.Deactivate { .init(contract: contract, inlineHookId: inlineHookId) }
}

extension Okta.Path.Api.V1.InlineHooksStep.Lifecycle.Deactivate {
    public func callAsFunction() async throws(Okta.Failure) -> Okta.InlineHook { try await self.contract.api.v1.inlineHooks.lifecycle.deactivate(inlineHookId: self.inlineHookId) }
}
