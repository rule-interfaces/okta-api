public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.IdentitySourcesStep {
    public struct UsersStep: Sendable {
        package let contract: OktaContracts.API
        package let identitySourceId: String
        package let externalId: String
    }
}

extension Okta.Path.Api.V1.IdentitySourcesStep {
    public func users(_ externalId: String) -> Okta.Path.Api.V1.IdentitySourcesStep.UsersStep { .init(contract: contract, identitySourceId: identitySourceId, externalId: externalId) }
}

extension Okta.Path.Api.V1.IdentitySourcesStep.UsersStep {
    public func get() async throws(Okta.Failure) -> Okta.UserResponseSchema {
        try await self.contract.api.v1.identitySources.users.get(identitySourceId: self.identitySourceId, externalId: self.externalId)
    }

    public func replace(externalId: String? = nil, profile: Okta.IdentitySourceUserProfileForUpsertRequired? = nil) async throws(Okta.Failure) -> Okta.UserResponseSchema {
        try await self.contract.api.v1.identitySources.users.replace(
            identitySourceId: self.identitySourceId,
            externalId: self.externalId,
            OktaContracts3.Api.V1.IdentitySources.Users.Request.Replace(externalId: externalId, profile: profile)
        )
    }

    public func update(profile: Okta.IdentitySourceUserProfileForUpsertRequired? = nil) async throws(Okta.Failure) -> Okta.UserResponseSchema {
        try await self.contract.api.v1.identitySources.users.update(
            identitySourceId: self.identitySourceId,
            externalId: self.externalId,
            OktaContracts3.Api.V1.IdentitySources.Users.Request.Update(profile: profile)
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.identitySources.users.delete(identitySourceId: self.identitySourceId, externalId: self.externalId) }
}
