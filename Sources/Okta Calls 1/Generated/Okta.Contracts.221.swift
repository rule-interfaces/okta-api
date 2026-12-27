import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.AppsStep.Credentials.Keys {
    public struct Generate: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep.Credentials.Keys {
    public var generate: Okta.Path.Api.V1.AppsStep.Credentials.Keys.Generate { .init(contract: contract, appId: appId) }
}

extension Okta.Path.Api.V1.AppsStep.Credentials.Keys.Generate {
    public func callAsFunction(validityYears: Int64) async throws(Okta.Failure) -> Okta.JsonWebKey {
        try await self.contract.api.v1.apps.credentials.keys.generate(
            appId: self.appId,
            OktaContracts1.Api.V1.Apps.Credentials.Keys.Generate.RequestValues.CallAsFunctionQuery(validityYears: validityYears)
        )
    }
}
