public import Coder
public import IETF_RFC_3339
public import JSON
import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1 {
    public struct Orgs: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var orgs: Okta.Path.Api.V1.Orgs { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Orgs {
    public func create(
        admin: Okta.OrgCreationAdmin,
        name: String,
        subdomain: String,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: String? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        settings: JSON? = nil,
        status: String? = nil,
        token: String? = nil,
        tokenType: String? = nil,
        website: String? = nil,
        links: JSON? = nil
    ) async throws(Okta.Failure) -> Okta.ChildOrg {
        try await self.contract.api.v1.orgs.create(
            OktaContracts4.Api.V1.Orgs.Request.Create(
                admin: admin,
                name: name,
                subdomain: subdomain,
                created: created,
                id: id,
                lastUpdated: lastUpdated,
                settings: settings,
                status: status,
                token: token,
                tokenType: tokenType,
                website: website,
                links: links
            )
        )
    }
}
