public import Coder
public import IETF_RFC_3339
public import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1 {
    public struct Org: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var org: Okta.Path.Api.V1.Org { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Org {
    public func get() async throws(Okta.Failure) -> Okta.OrgSetting { try await self.contract.api.v1.org.get() }

    public func create(
        address1: String? = nil,
        address2: String? = nil,
        city: String? = nil,
        companyName: String? = nil,
        country: String? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endUserSupportHelpUrl: String? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: String? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        phoneNumber: String? = nil,
        postalCode: String? = nil,
        state: String? = nil,
        status: OktaContracts4.Api.V1.Org.Request.Create.Status? = nil,
        subdomain: String? = nil,
        supportPhoneNumber: String? = nil,
        website: String? = nil,
        links: Okta.OrgGeneralSettingLinks? = nil
    ) async throws(Okta.Failure) -> Okta.OrgSetting {
        try await self.contract.api.v1.org.create(
            Self.createRequest(
                address1: address1,
                address2: address2,
                city: city,
                companyName: companyName,
                country: country,
                created: created,
                endUserSupportHelpUrl: endUserSupportHelpUrl,
                expiresAt: expiresAt,
                id: id,
                lastUpdated: lastUpdated,
                phoneNumber: phoneNumber,
                postalCode: postalCode,
                state: state,
                status: status,
                subdomain: subdomain,
                supportPhoneNumber: supportPhoneNumber,
                website: website,
                links: links
            )
        )
    }

    @inline(never)
    private static func createRequest(
        address1: String? = nil,
        address2: String? = nil,
        city: String? = nil,
        companyName: String? = nil,
        country: String? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endUserSupportHelpUrl: String? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: String? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        phoneNumber: String? = nil,
        postalCode: String? = nil,
        state: String? = nil,
        status: OktaContracts4.Api.V1.Org.Request.Create.Status? = nil,
        subdomain: String? = nil,
        supportPhoneNumber: String? = nil,
        website: String? = nil,
        links: Okta.OrgGeneralSettingLinks? = nil
    ) -> OktaContracts4.Api.V1.Org.Request.Create {
        OktaContracts4.Api.V1.Org.Request.Create(
            address1: address1,
            address2: address2,
            city: city,
            companyName: companyName,
            country: country,
            created: created,
            endUserSupportHelpUrl: endUserSupportHelpUrl,
            expiresAt: expiresAt,
            id: id,
            lastUpdated: lastUpdated,
            phoneNumber: phoneNumber,
            postalCode: postalCode,
            state: state,
            status: status,
            subdomain: subdomain,
            supportPhoneNumber: supportPhoneNumber,
            website: website,
            links: links
        )
    }

    public func replace(
        address1: String? = nil,
        address2: String? = nil,
        city: String? = nil,
        companyName: String? = nil,
        country: String? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endUserSupportHelpUrl: String? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: String? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        phoneNumber: String? = nil,
        postalCode: String? = nil,
        state: String? = nil,
        status: OktaContracts4.Api.V1.Org.Request.Replace.Status? = nil,
        subdomain: String? = nil,
        supportPhoneNumber: String? = nil,
        website: String? = nil,
        links: Okta.OrgGeneralSettingLinks? = nil
    ) async throws(Okta.Failure) -> Okta.OrgSetting {
        try await self.contract.api.v1.org.replace(
            Self.replaceRequest(
                address1: address1,
                address2: address2,
                city: city,
                companyName: companyName,
                country: country,
                created: created,
                endUserSupportHelpUrl: endUserSupportHelpUrl,
                expiresAt: expiresAt,
                id: id,
                lastUpdated: lastUpdated,
                phoneNumber: phoneNumber,
                postalCode: postalCode,
                state: state,
                status: status,
                subdomain: subdomain,
                supportPhoneNumber: supportPhoneNumber,
                website: website,
                links: links
            )
        )
    }

    @inline(never)
    private static func replaceRequest(
        address1: String? = nil,
        address2: String? = nil,
        city: String? = nil,
        companyName: String? = nil,
        country: String? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endUserSupportHelpUrl: String? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: String? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        phoneNumber: String? = nil,
        postalCode: String? = nil,
        state: String? = nil,
        status: OktaContracts4.Api.V1.Org.Request.Replace.Status? = nil,
        subdomain: String? = nil,
        supportPhoneNumber: String? = nil,
        website: String? = nil,
        links: Okta.OrgGeneralSettingLinks? = nil
    ) -> OktaContracts4.Api.V1.Org.Request.Replace {
        OktaContracts4.Api.V1.Org.Request.Replace(
            address1: address1,
            address2: address2,
            city: city,
            companyName: companyName,
            country: country,
            created: created,
            endUserSupportHelpUrl: endUserSupportHelpUrl,
            expiresAt: expiresAt,
            id: id,
            lastUpdated: lastUpdated,
            phoneNumber: phoneNumber,
            postalCode: postalCode,
            state: state,
            status: status,
            subdomain: subdomain,
            supportPhoneNumber: supportPhoneNumber,
            website: website,
            links: links
        )
    }
}
