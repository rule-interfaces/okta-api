public import Okta_Calls_1

extension Okta.Path.Api.V1.DirectoriesStep {
    public struct GroupsStep: Sendable {
        package let contract: OktaContracts.API
        package let appInstanceId: String
        package let groupId: String
    }
}

extension Okta.Path.Api.V1.DirectoriesStep {
    public func groups(_ groupId: String) -> Okta.Path.Api.V1.DirectoriesStep.GroupsStep { .init(contract: contract, appInstanceId: appInstanceId, groupId: groupId) }
}
