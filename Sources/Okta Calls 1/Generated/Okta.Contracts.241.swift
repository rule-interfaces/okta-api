import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.AppsStep {
    public struct Groups: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.AppsStep {
    public var groups: Okta.Path.Api.V1.AppsStep.Groups { .init(contract: contract, appId: appId) }
}

extension Okta.Path.Api.V1.AppsStep.Groups {
    public func list(q: String? = nil, after: String? = nil, limit: Int32? = nil, expand: String? = nil) async throws(Okta.Failure) -> [Okta.ApplicationGroupAssignment] {
        try await self.contract.api.v1.apps.groups.list(appId: self.appId, OktaContracts1.Api.V1.Apps.Groups.Request.ListQuery(q: q, after: after, limit: limit, expand: expand))
    }
}
