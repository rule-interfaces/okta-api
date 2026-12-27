import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1 {
    public struct Realms: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var realms: Okta.Path.Api.V1.Realms { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Realms {
    public func list(limit: Int32? = nil, after: String? = nil, search: String? = nil, sortBy: String? = nil, sortOrder: String? = nil) async throws(Okta.Failure) -> [Okta.Realm] {
        try await self.contract.api.v1.realms.list(OktaContracts5.Api.V1.Realms.Request.ListQuery(limit: limit, after: after, search: search, sortBy: sortBy, sortOrder: sortOrder))
    }

    public func create(profile: Okta.RealmProfile? = nil) async throws(Okta.Failure) -> Okta.Realm {
        try await self.contract.api.v1.realms.create(OktaContracts5.Api.V1.Realms.Request.Create(profile: profile))
    }
}
