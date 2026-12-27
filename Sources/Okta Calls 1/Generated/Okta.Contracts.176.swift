public import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Org {
    public struct ContactsStep: Sendable {
        package let contract: OktaContracts.API
        package let contactType: String
    }
}

extension Okta.Path.Api.V1.Org {
    public func contacts(_ contactType: String) -> Okta.Path.Api.V1.Org.ContactsStep { .init(contract: contract, contactType: contactType) }
}

extension Okta.Path.Api.V1.Org.ContactsStep {
    public func get() async throws(Okta.Failure) -> Okta.OrgContactUser { try await self.contract.api.v1.org.contacts.get(contactType: self.contactType) }

    public func replace(userId: String? = nil, links: OktaContracts4.Api.V1.Org.Contacts.Request.Replace.Links? = nil) async throws(Okta.Failure) -> Okta.OrgContactUser {
        try await self.contract.api.v1.org.contacts.replace(contactType: self.contactType, OktaContracts4.Api.V1.Org.Contacts.Request.Replace(userId: userId, links: links))
    }
}
