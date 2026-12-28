public import Okta_Calls_1

extension Okta.Path.Api.V1.RealmAssignmentsStep {
    public struct Lifecycle: Sendable {
        package let contract: OktaContracts.API
        package let assignmentId: String
    }
}

extension Okta.Path.Api.V1.RealmAssignmentsStep {
    public var lifecycle: Okta.Path.Api.V1.RealmAssignmentsStep.Lifecycle { .init(contract: contract, assignmentId: assignmentId) }
}
