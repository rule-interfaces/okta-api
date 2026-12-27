import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1.Org.Privacy.Aerial {
    public struct Grant: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Org.Privacy.Aerial {
    public var grant: Okta.Path.Api.V1.Org.Privacy.Aerial.Grant { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Org.Privacy.Aerial.Grant {
    public func callAsFunction(accountId: String) async throws(Okta.Failure) -> Okta.OrgAerialConsentDetails {
        try await self.contract.api.v1.org.privacy.aerial.grant(OktaContracts4.Api.V1.Org.Privacy.Aerial.Grant.RequestValues.CallAsFunction(accountId: accountId))
    }
}
