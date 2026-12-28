public import Okta_Calls_1
public import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct EmailServersStep: Sendable {
        package let contract: OktaContracts.API
        package let emailServerId: String
    }
}

extension Okta.Path.Api.V1 {
    public func emailServers(_ emailServerId: String) -> Okta.Path.Api.V1.EmailServersStep { .init(contract: contract, emailServerId: emailServerId) }
}

extension Okta.Path.Api.V1.EmailServersStep {
    public func get() async throws(Okta.Failure) -> OktaContracts3.Api.V1.EmailServers.Reply.GetEmailServerId { try await self.contract.api.v1.emailServers.get(emailServerId: self.emailServerId) }

    public func update(_ request: OktaContracts3.Api.V1.EmailServers.Request.UpdateBody) async throws(Okta.Failure) -> OktaContracts3.Api.V1.EmailServers.Reply.Update {
        try await self.contract.api.v1.emailServers.update(emailServerId: self.emailServerId, request)
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.emailServers.delete(emailServerId: self.emailServerId) }

    public func test(fromAddress: String, toAddress: String) async throws(Okta.Failure) {
        try await self.contract.api.v1.emailServers.test(emailServerId: self.emailServerId, OktaContracts3.Api.V1.EmailServers.Request.Test(fromAddress: fromAddress, toAddress: toAddress))
    }
}
