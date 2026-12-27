public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1.UsersStep {
    public struct PrimaryUser: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
        package let relationshipName: String
        package let primaryUserId: String
    }
}

extension Okta.Path.Api.V1.UsersStep {
    public func primaryUser(_ relationshipName: String, _ primaryUserId: String) -> Okta.Path.Api.V1.UsersStep.PrimaryUser {
        .init(contract: contract, userId: userId, relationshipName: relationshipName, primaryUserId: primaryUserId)
    }
}

extension Okta.Path.Api.V1.UsersStep.PrimaryUser {
    public func replace() async throws(Okta.Failure) {
        try await self.contract.api.v1.users.linkedObjects.replace(userId: self.userId, relationshipName: self.relationshipName, primaryUserId: self.primaryUserId)
    }
}
