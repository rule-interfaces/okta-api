import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1.RealmAssignments {
    public struct Operations: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.RealmAssignments {
    public var operations: Okta.Path.Api.V1.RealmAssignments.Operations { .init(contract: contract) }
}

extension Okta.Path.Api.V1.RealmAssignments.Operations {
    public func list(limit: Int64? = nil, after: String? = nil) async throws(Okta.Failure) -> [Okta.RealmAssignmentOperationResponse] {
        try await self.contract.api.v1.realmAssignments.operations.list(OktaContracts5.Api.V1.RealmAssignments.Operations.Request.ListQuery(limit: limit, after: after))
    }

    public func create(assignmentId: String? = nil) async throws(Okta.Failure) -> Okta.RealmAssignmentOperationResponse {
        try await self.contract.api.v1.realmAssignments.operations.create(OktaContracts5.Api.V1.RealmAssignments.Operations.Request.Create(assignmentId: assignmentId))
    }
}
