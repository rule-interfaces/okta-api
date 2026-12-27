public import Form
public import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1 {
    public struct EmailDomains: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var emailDomains: Okta.Path.Api.V1.EmailDomains { .init(contract: contract) }
}

extension Okta.Path.Api.V1.EmailDomains {
    public func list(expand: Okta.Joined<String>? = nil) async throws(Okta.Failure) -> [Okta.EmailDomainResponseWithEmbedded] {
        try await self.contract.api.v1.emailDomains.list(OktaContracts3.Api.V1.EmailDomains.Request.ListQuery(expand: expand))
    }

    public func create(
        _ query: OktaContracts3.Api.V1.EmailDomains.Request.CreateQuery,
        _ request: OktaContracts3.Api.V1.EmailDomains.Request.Create
    ) async throws(Okta.Failure) -> Okta.EmailDomainResponse {
        try await self.contract.api.v1.emailDomains.create(query, request)
    }
}
