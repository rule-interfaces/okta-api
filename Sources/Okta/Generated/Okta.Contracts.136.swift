public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1 {
    public struct RealmsStep: Sendable {
        package let contract: OktaContracts.API
        package let realmId: String
    }
}

extension Okta.Path.Api.V1 {
    public func realms(_ realmId: String) -> Okta.Path.Api.V1.RealmsStep { .init(contract: contract, realmId: realmId) }
}

extension Okta.Path.Api.V1.RealmsStep {
    public func get() async throws(Okta.Failure) -> Okta.Realm { try await self.contract.api.v1.realms.get(realmId: self.realmId) }

    public func replace(profile: Okta.RealmProfile? = nil) async throws(Okta.Failure) -> Okta.Realm {
        try await self.contract.api.v1.realms.replace(realmId: self.realmId, OktaContracts5.Api.V1.Realms.Request.Replace(profile: profile))
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.realms.delete(realmId: self.realmId) }
}
