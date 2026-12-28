public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.UsersStep.Factors {
    public struct Questions: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep.Factors {
    public var questions: Okta.Path.Api.V1.UsersStep.Factors.Questions { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.Factors.Questions {
    public func list() async throws(Okta.Failure) -> [Okta.UserFactorSecurityQuestionProfile] { try await self.contract.api.v1.users.factors.questions.list(userId: self.userId) }
}
