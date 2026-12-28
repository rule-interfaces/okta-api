public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1.RealmAssignmentsStep.Lifecycle {
    public struct Deactivate: Sendable {
        package let contract: OktaContracts.API
        package let assignmentId: String
    }
}

extension Okta.Path.Api.V1.RealmAssignmentsStep.Lifecycle {
    public var deactivate: Okta.Path.Api.V1.RealmAssignmentsStep.Lifecycle.Deactivate { .init(contract: contract, assignmentId: assignmentId) }
}

extension Okta.Path.Api.V1.RealmAssignmentsStep.Lifecycle.Deactivate {
    public func callAsFunction() async throws(Okta.Failure) { try await self.contract.api.v1.realmAssignments.lifecycle.deactivate(assignmentId: self.assignmentId) }
}
