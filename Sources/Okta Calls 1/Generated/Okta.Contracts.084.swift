public import Coder
public import IETF_RFC_3339
public import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1 {
    public struct EventHooks: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var eventHooks: Okta.Path.Api.V1.EventHooks { .init(contract: contract) }
}

extension Okta.Path.Api.V1.EventHooks {
    public func list() async throws(Okta.Failure) -> [Okta.EventHook] { try await self.contract.api.v1.eventHooks.list() }

    public func create(
        channel: Okta.EventHookChannel,
        events: Okta.EventSubscriptions,
        name: String,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBy: String? = nil,
        description: String? = nil,
        id: String? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        status: OktaContracts3.Api.V1.EventHooks.Request.Create.Status? = nil,
        verificationStatus: OktaContracts3.Api.V1.EventHooks.Request.Create.VerificationStatus? = nil,
        links: OktaContracts3.Api.V1.EventHooks.Request.Create.Links? = nil
    ) async throws(Okta.Failure) -> Okta.EventHook {
        try await self.contract.api.v1.eventHooks.create(
            OktaContracts3.Api.V1.EventHooks.Request.Create(
                channel: channel,
                events: events,
                name: name,
                created: created,
                createdBy: createdBy,
                description: description,
                id: id,
                lastUpdated: lastUpdated,
                status: status,
                verificationStatus: verificationStatus,
                links: links
            )
        )
    }
}
