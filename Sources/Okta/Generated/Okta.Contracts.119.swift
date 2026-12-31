public import Okta_Calls_1
public import Okta_Contracts_4

extension Okta.Path.Api.V1.PoliciesStep {
    public struct App: Sendable {
        package let contract: OktaContracts.API
        package let policyId: String
    }
}

extension Okta.Path.Api.V1.PoliciesStep {
    public var app: Okta.Path.Api.V1.PoliciesStep.App { .init(contract: contract, policyId: policyId) }
}

extension Okta.Path.Api.V1.PoliciesStep.App {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(Okta.Failure) -> [OktaContracts4.Api.V1.Policies.App.Reply.List] { try await self.contract.api.v1.policies.app.list(policyId: self.policyId) }
}
