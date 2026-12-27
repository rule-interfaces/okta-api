public import Okta_Calls_1

extension Okta.Path.Api.V1.UsersStep {
    public struct LinkedObjects: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep {
    public var linkedObjects: Okta.Path.Api.V1.UsersStep.LinkedObjects { .init(contract: contract, userId: userId) }
}
