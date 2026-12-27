public import Coder
public import IETF_RFC_3339
public import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1 {
    public struct ApiTokensStep: Sendable {
        package let contract: OktaContracts.API
        package let apiTokenId: String
    }
}

extension Okta.Path.Api.V1 {
    public func apiTokens(_ apiTokenId: String) -> Okta.Path.Api.V1.ApiTokensStep { .init(contract: contract, apiTokenId: apiTokenId) }
}

extension Okta.Path.Api.V1.ApiTokensStep {
    public func get() async throws(Okta.Failure) -> Okta.ApiToken { try await self.contract.api.v1.apiTokens.get(apiTokenId: self.apiTokenId) }

    public func replace(
        clientName: String? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        name: String? = nil,
        network: OktaContracts1.Api.V1.ApiTokens.Request.Replace.Network? = nil,
        userId: String? = nil
    ) async throws(Okta.Failure) -> Okta.ApiToken {
        try await self.contract.api.v1.apiTokens.replace(
            apiTokenId: self.apiTokenId,
            OktaContracts1.Api.V1.ApiTokens.Request.Replace(clientName: clientName, created: created, name: name, network: network, userId: userId)
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.apiTokens.delete(apiTokenId: self.apiTokenId) }
}
