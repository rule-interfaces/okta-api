public import Okta_Calls_1
import Okta_Contracts_5
public import Okta_Types

extension Okta.Path.Api.V1.UsersStep {
    public struct LinkedObject: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
        package let relationshipName: String
    }
}

extension Okta.Path.Api.V1.UsersStep {
    public func linkedObject(_ relationshipName: String) -> Okta.Path.Api.V1.UsersStep.LinkedObject { .init(contract: contract, userId: userId, relationshipName: relationshipName) }
}

extension Okta.Path.Api.V1.UsersStep.LinkedObject {
    public func list() async throws(Okta.Failure) -> [Okta.ResponseLinks] { try await self.contract.api.v1.users.linkedObjects.list(userId: self.userId, relationshipName: self.relationshipName) }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.users.linkedObjects.delete(userId: self.userId, relationshipName: self.relationshipName) }
}
