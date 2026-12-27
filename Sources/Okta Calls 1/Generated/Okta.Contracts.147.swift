public import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1.Org {
    public struct Contacts: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Org {
    public var contacts: Okta.Path.Api.V1.Org.Contacts { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Org.Contacts {
    public func list() async throws(Okta.Failure) -> [OktaContracts4.Api.V1.Org.Contacts.Reply.List] { try await self.contract.api.v1.org.contacts.list() }
}
