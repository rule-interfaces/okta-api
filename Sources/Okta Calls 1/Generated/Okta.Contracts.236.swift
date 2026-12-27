import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.AppsStep {
    public struct FederatedClaims: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep {
    public var federatedClaims: Okta.Path.Api.V1.AppsStep.FederatedClaims { .init(contract: contract, appId: appId) }
}

extension Okta.Path.Api.V1.AppsStep.FederatedClaims {
    public func list() async throws(Okta.Failure) -> [Okta.FederatedClaim] { try await self.contract.api.v1.apps.federatedClaims.list(appId: self.appId) }

    public func create(expression: String? = nil, name: String? = nil) async throws(Okta.Failure) -> Okta.FederatedClaim {
        try await self.contract.api.v1.apps.federatedClaims.create(appId: self.appId, OktaContracts1.Api.V1.Apps.FederatedClaims.Request.Create(expression: expression, name: name))
    }
}
