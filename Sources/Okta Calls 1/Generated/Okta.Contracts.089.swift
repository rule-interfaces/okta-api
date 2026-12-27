public import Coder
public import IETF_RFC_3339
public import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.Groups {
    public struct RulesStep: Sendable {
        package let contract: OktaContracts.API
        package let groupRuleId: String
    }
}

extension Okta.Path.Api.V1.Groups {
    public func rules(_ groupRuleId: String) -> Okta.Path.Api.V1.Groups.RulesStep { .init(contract: contract, groupRuleId: groupRuleId) }
}

extension Okta.Path.Api.V1.Groups.RulesStep {
    public func get(expand: String? = nil) async throws(Okta.Failure) -> Okta.GroupRule {
        try await self.contract.api.v1.groups.rules.get(groupRuleId: self.groupRuleId, OktaContracts3.Api.V1.Groups.Rules.Request.GetQuery(expand: expand))
    }

    public func replace(
        actions: Okta.GroupRuleAction? = nil,
        conditions: Okta.GroupRuleConditions? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: String? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        name: String? = nil,
        status: OktaContracts3.Api.V1.Groups.Rules.Request.Replace.Status? = nil,
        type: String? = nil,
        embedded: OktaContracts3.Api.V1.Groups.Rules.Request.Replace.Embedded? = nil
    ) async throws(Okta.Failure) -> Okta.GroupRule {
        try await self.contract.api.v1.groups.rules.replace(
            groupRuleId: self.groupRuleId,
            OktaContracts3.Api.V1.Groups.Rules.Request.Replace(
                actions: actions,
                conditions: conditions,
                created: created,
                id: id,
                lastUpdated: lastUpdated,
                name: name,
                status: status,
                type: type,
                embedded: embedded
            )
        )
    }

    public func delete(removeUsers: Bool? = nil) async throws(Okta.Failure) {
        try await self.contract.api.v1.groups.rules.delete(groupRuleId: self.groupRuleId, OktaContracts3.Api.V1.Groups.Rules.Request.DeleteQuery(removeUsers: removeUsers))
    }
}
