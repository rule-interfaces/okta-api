public import Okta_Contracts_2
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct Behaviors: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var behaviors: Okta.Path.Api.V1.Behaviors { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Behaviors {
    public func list() async throws(Okta.Failure) -> [OktaContracts2.Api.V1.Behaviors.Reply.List] { try await self.contract.api.v1.behaviors.list() }

    public func create(_ request: OktaContracts2.Api.V1.Behaviors.Request.CreateBody) async throws(Okta.Failure) -> OktaContracts2.Api.V1.Behaviors.Reply.Create {
        try await self.contract.api.v1.behaviors.create(request)
    }
}
