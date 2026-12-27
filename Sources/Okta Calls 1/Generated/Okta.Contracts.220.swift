import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.AppsStep.Credentials {
    public struct Keys: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep.Credentials {
    public var keys: Okta.Path.Api.V1.AppsStep.Credentials.Keys { .init(contract: contract, appId: appId) }
}

extension Okta.Path.Api.V1.AppsStep.Credentials.Keys {
    public func list() async throws(Okta.Failure) -> [Okta.JsonWebKey] { try await self.contract.api.v1.apps.credentials.keys.list(appId: self.appId) }
}
