public import Okta_Calls_1
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Integrations.Api.V1 {
    public struct ApiServices: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Integrations.Api.V1 {
    public var apiServices: Okta.Path.Integrations.Api.V1.ApiServices { .init(contract: contract) }
}

extension Okta.Path.Integrations.Api.V1.ApiServices {
    public func list(after: String? = nil) async throws(Okta.Failure) -> [Okta.APIServiceIntegrationInstance] {
        try await self.contract.integrations.api.v1.apiServices.list(OktaContracts.API.Integrations.Api.V1.ApiServices.Request.ListQuery(after: after))
    }

    public func create(
        grantedScopes: [String],
        type: String,
        properties: [String: OktaContracts.API.Integrations.Api.V1.ApiServices.Request.Create.Properties]? = nil
    ) async throws(Okta.Failure) -> Okta.PostAPIServiceIntegrationInstance {
        try await self.contract.integrations.api.v1.apiServices.create(
            OktaContracts.API.Integrations.Api.V1.ApiServices.Request.Create(grantedScopes: grantedScopes, type: type, properties: properties)
        )
    }
}
