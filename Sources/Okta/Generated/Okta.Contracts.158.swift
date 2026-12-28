public import Okta_Calls_1
public import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.UsersStep {
    public struct Classification: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep {
    public var classification: Okta.Path.Api.V1.UsersStep.Classification { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.Classification {
    public func get() async throws(Okta.Failure) -> Okta.UserClassification { try await self.contract.api.v1.users.classification.get(userId: self.userId) }

    public func replace(type: OktaContracts5.Api.V1.Users.Classification.Request.Replace.TypeValue? = nil) async throws(Okta.Failure) -> Okta.UserClassification {
        try await self.contract.api.v1.users.classification.replace(userId: self.userId, OktaContracts5.Api.V1.Users.Classification.Request.Replace(type: type))
    }
}
