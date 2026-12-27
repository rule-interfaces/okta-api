public import Coder
public import IETF_RFC_3339
public import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Iam {
    public struct ResourceSetsStep: Sendable {
        package let contract: OktaContracts.API
        package let resourceSetIdOrLabel: String
    }
}

extension Okta.Path.Api.V1.Iam {
    public func resourceSets(_ resourceSetIdOrLabel: String) -> Okta.Path.Api.V1.Iam.ResourceSetsStep { .init(contract: contract, resourceSetIdOrLabel: resourceSetIdOrLabel) }
}

extension Okta.Path.Api.V1.Iam.ResourceSetsStep {
    public func get() async throws(Okta.Failure) -> Okta.ResourceSet { try await self.contract.api.v1.iam.resourceSets.get(resourceSetIdOrLabel: self.resourceSetIdOrLabel) }

    public func replace(
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        id: String? = nil,
        label: String? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        links: OktaContracts3.Api.V1.Iam.ResourceSets.Request.Replace.Links? = nil
    ) async throws(Okta.Failure) -> Okta.ResourceSet {
        try await self.contract.api.v1.iam.resourceSets.replace(
            resourceSetIdOrLabel: self.resourceSetIdOrLabel,
            OktaContracts3.Api.V1.Iam.ResourceSets.Request.Replace(created: created, description: description, id: id, label: label, lastUpdated: lastUpdated, links: links)
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.iam.resourceSets.delete(resourceSetIdOrLabel: self.resourceSetIdOrLabel) }
}
