import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1 {
    public struct ApiTokens: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var apiTokens: Okta.Path.Api.V1.ApiTokens { .init(contract: contract) }
}

extension Okta.Path.Api.V1.ApiTokens {
    public func list() async throws(Okta.Failure) -> [Okta.ApiToken] { try await self.contract.api.v1.apiTokens.list() }
}
