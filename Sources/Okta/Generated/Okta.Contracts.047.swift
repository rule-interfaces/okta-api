public import Okta_Calls_1

extension Okta.Path.Api.V1 {
    public struct DirectoriesStep: Sendable {
        package let contract: OktaContracts.API
        package let appInstanceId: String
    }
}

extension Okta.Path.Api.V1 {
    public func directories(_ appInstanceId: String) -> Okta.Path.Api.V1.DirectoriesStep { .init(contract: contract, appInstanceId: appInstanceId) }
}
