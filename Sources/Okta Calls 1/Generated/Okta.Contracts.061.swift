import Okta_Contracts_1
public import Okta_Types

extension Okta.Path.Api.V1.ApiTokens {
    public struct Current: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.ApiTokens {
    public var current: Okta.Path.Api.V1.ApiTokens.Current { .init(contract: contract) }
}

extension Okta.Path.Api.V1.ApiTokens.Current {
    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.apiTokens.current.delete() }
}
