public import Coder
public import IETF_RFC_3339
import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Meta.Types {
    public struct User: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Meta.Types {
    public var user: Okta.Path.Api.V1.Meta.Types.User { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Meta.Types.User {
    public func list() async throws(Okta.Failure) -> [Okta.UserType] { try await self.contract.api.v1.meta.types.user.list() }

    public func create(
        displayName: String,
        name: String,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBy: String? = nil,
        default: Bool? = nil,
        description: String? = nil,
        id: String? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUpdatedBy: String? = nil,
        links: Okta.UserTypeLinks? = nil
    ) async throws(Okta.Failure) -> Okta.UserType {
        try await self.contract.api.v1.meta.types.user.create(
            OktaContracts4.Api.V1.Meta.Types.User.Request.Create(
                displayName: displayName,
                name: name,
                created: created,
                createdBy: createdBy,
                default: `default`,
                description: description,
                id: id,
                lastUpdated: lastUpdated,
                lastUpdatedBy: lastUpdatedBy,
                links: links
            )
        )
    }
}
