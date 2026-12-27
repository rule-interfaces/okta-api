import Okta_Contracts_1
public import Okta_Types

extension Okta.Path.Api.V1.AppsStep {
    public struct InterclientTargetApps: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep {
    public var interclientTargetApps: Okta.Path.Api.V1.AppsStep.InterclientTargetApps { .init(contract: contract, appId: appId) }
}

extension Okta.Path.Api.V1.AppsStep.InterclientTargetApps {
    public func list() async throws(Okta.Failure) -> [String] { try await self.contract.api.v1.apps.interclientTargetApps.list(appId: self.appId) }
}
