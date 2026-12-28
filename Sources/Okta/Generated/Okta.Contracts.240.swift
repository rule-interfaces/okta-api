public import Okta_Calls_1
public import Okta_Types

extension Okta.Path.Oauth2.V1.ClientsStep {
    public struct Roles: Sendable {
        package let contract: OktaContracts.API
        package let clientId: String
    }
}

extension Okta.Path.Oauth2.V1.ClientsStep {
    public var roles: Okta.Path.Oauth2.V1.ClientsStep.Roles { .init(contract: contract, clientId: clientId) }
}

extension Okta.Path.Oauth2.V1.ClientsStep.Roles {
    public func list() async throws(Okta.Failure) -> [OktaContracts.API.Oauth2.V1.Clients.Roles.Reply.List] { try await self.contract.oauth2.v1.clients.roles.list(clientId: self.clientId) }

    public func create(_ request: OktaContracts.API.Oauth2.V1.Clients.Roles.Request.CreateBody) async throws(Okta.Failure) -> OktaContracts.API.Oauth2.V1.Clients.Roles.Reply.Create {
        try await self.contract.oauth2.v1.clients.roles.create(clientId: self.clientId, request)
    }
}
