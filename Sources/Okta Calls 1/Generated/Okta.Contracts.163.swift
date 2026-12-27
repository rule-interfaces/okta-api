import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1.Org.Privacy.Aerial {
    public struct Revoke: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Org.Privacy.Aerial {
    public var revoke: Okta.Path.Api.V1.Org.Privacy.Aerial.Revoke { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Org.Privacy.Aerial.Revoke {
    public func callAsFunction(accountId: String) async throws(Okta.Failure) -> Okta.OrgAerialConsentRevoked {
        try await self.contract.api.v1.org.privacy.aerial.revoke(OktaContracts4.Api.V1.Org.Privacy.Aerial.Revoke.RequestValues.CallAsFunction(accountId: accountId))
    }
}
