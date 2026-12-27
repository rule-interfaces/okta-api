import Okta_Contracts_1
public import Okta_Types

extension Okta.Path.Api.V1.AppInstances.Oauth2 {
    public struct Callback: Sendable {
        package let contract: OktaContracts.API
        package let appName: String
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppInstances.Oauth2 {
    public var callback: Okta.Path.Api.V1.AppInstances.Oauth2.Callback { .init(contract: contract, appName: appName, appId: appId) }
}

extension Okta.Path.Api.V1.AppInstances.Oauth2.Callback {
    public func create(code: String? = nil, state: String? = nil) async throws(Okta.Failure) {
        try await self.contract.api.v1.apps.oauth2.callback.create(appName: self.appName, appId: self.appId, OktaContracts1.Api.V1.Apps.Oauth2.Callback.Request.CreateQuery(code: code, state: state))
    }
}
