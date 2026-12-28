public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1 {
    public struct RealmAssignmentsStep: Sendable {
        package let contract: OktaContracts.API
        package let assignmentId: String
    }
}

extension Okta.Path.Api.V1 {
    public func realmAssignments(_ assignmentId: String) -> Okta.Path.Api.V1.RealmAssignmentsStep { .init(contract: contract, assignmentId: assignmentId) }
}

extension Okta.Path.Api.V1.RealmAssignmentsStep {
    public func get() async throws(Okta.Failure) -> Okta.RealmAssignment { try await self.contract.api.v1.realmAssignments.get(assignmentId: self.assignmentId) }

    public func replace(actions: Okta.Actions? = nil, conditions: Okta.Conditions? = nil, name: String? = nil, priority: Int64? = nil) async throws(Okta.Failure) -> Okta.RealmAssignment {
        try await self.contract.api.v1.realmAssignments.replace(
            assignmentId: self.assignmentId,
            OktaContracts5.Api.V1.RealmAssignments.Request.Replace(actions: actions, conditions: conditions, name: name, priority: priority)
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.realmAssignments.delete(assignmentId: self.assignmentId) }
}
