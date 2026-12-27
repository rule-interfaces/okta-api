public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.IdentitySourcesStep {
    public struct Users: Sendable {
        package let contract: OktaContracts.API
        package let identitySourceId: String
    }
}

extension Okta.Path.Api.V1.IdentitySourcesStep {
    public var users: Okta.Path.Api.V1.IdentitySourcesStep.Users { .init(contract: contract, identitySourceId: identitySourceId) }
}

extension Okta.Path.Api.V1.IdentitySourcesStep.Users {
    public func create(externalId: String? = nil, profile: Okta.IdentitySourceUserProfileForUpsertRequired? = nil) async throws(Okta.Failure) {
        try await self.contract.api.v1.identitySources.users.create(
            identitySourceId: self.identitySourceId,
            OktaContracts3.Api.V1.IdentitySources.Users.Request.Create(externalId: externalId, profile: profile)
        )
    }
}
