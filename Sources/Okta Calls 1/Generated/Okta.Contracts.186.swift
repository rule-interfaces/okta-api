import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1 {
    public struct RealmAssignments: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var realmAssignments: Okta.Path.Api.V1.RealmAssignments { .init(contract: contract) }
}

extension Okta.Path.Api.V1.RealmAssignments {
    public func list(limit: Int64? = nil, after: String? = nil) async throws(Okta.Failure) -> [Okta.RealmAssignment] {
        try await self.contract.api.v1.realmAssignments.list(OktaContracts5.Api.V1.RealmAssignments.Request.ListQuery(limit: limit, after: after))
    }

    public func create(actions: Okta.Actions? = nil, conditions: Okta.Conditions? = nil, name: String? = nil, priority: Int64? = nil) async throws(Okta.Failure) -> Okta.RealmAssignment {
        try await self.contract.api.v1.realmAssignments.create(OktaContracts5.Api.V1.RealmAssignments.Request.Create(actions: actions, conditions: conditions, name: name, priority: priority))
    }
}
