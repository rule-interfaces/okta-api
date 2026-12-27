import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.Groups {
    public struct Rules: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Groups {
    public var rules: Okta.Path.Api.V1.Groups.Rules { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Groups.Rules {
    public func list(limit: Int32? = nil, after: String? = nil, search: String? = nil, expand: String? = nil) async throws(Okta.Failure) -> [Okta.GroupRule] {
        try await self.contract.api.v1.groups.rules.list(OktaContracts3.Api.V1.Groups.Rules.Request.ListQuery(limit: limit, after: after, search: search, expand: expand))
    }

    public func create(actions: Okta.GroupRuleAction? = nil, conditions: Okta.GroupRuleConditions? = nil, name: String? = nil, type: String? = nil) async throws(Okta.Failure) -> Okta.GroupRule {
        try await self.contract.api.v1.groups.rules.create(OktaContracts3.Api.V1.Groups.Rules.Request.Create(actions: actions, conditions: conditions, name: name, type: type))
    }
}
