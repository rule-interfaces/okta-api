import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1.Org.Privacy {
    public struct Aerial: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Org.Privacy {
    public var aerial: Okta.Path.Api.V1.Org.Privacy.Aerial { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Org.Privacy.Aerial {
    public func get() async throws(Okta.Failure) -> Okta.OrgAerialConsentDetails { try await self.contract.api.v1.org.privacy.aerial.get() }
}
