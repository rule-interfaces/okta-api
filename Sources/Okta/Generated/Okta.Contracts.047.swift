public import Okta_Calls_1

extension Okta.Path.Api.V1.DirectoriesStep {
    public struct Groups: Sendable {
        package let contract: OktaContracts.API
        package let appInstanceId: String
    }
}

extension Okta.Path.Api.V1.DirectoriesStep {
    public var groups: Okta.Path.Api.V1.DirectoriesStep.Groups { .init(contract: contract, appInstanceId: appInstanceId) }
}
