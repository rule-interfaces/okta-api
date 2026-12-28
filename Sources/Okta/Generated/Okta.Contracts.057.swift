public import Coder
public import IETF_RFC_3339
public import Okta_Calls_1
public import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1 {
    public struct EventHooksStep: Sendable {
        package let contract: OktaContracts.API
        package let eventHookId: String
    }
}

extension Okta.Path.Api.V1 {
    public func eventHooks(_ eventHookId: String) -> Okta.Path.Api.V1.EventHooksStep { .init(contract: contract, eventHookId: eventHookId) }
}

extension Okta.Path.Api.V1.EventHooksStep {
    public func get() async throws(Okta.Failure) -> Okta.EventHook { try await self.contract.api.v1.eventHooks.get(eventHookId: self.eventHookId) }

    public func replace(
        channel: Okta.EventHookChannel,
        events: Okta.EventSubscriptions,
        name: String,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBy: String? = nil,
        description: String? = nil,
        id: String? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        status: OktaContracts3.Api.V1.EventHooks.Request.Replace.Status? = nil,
        verificationStatus: OktaContracts3.Api.V1.EventHooks.Request.Replace.VerificationStatus? = nil,
        links: OktaContracts3.Api.V1.EventHooks.Request.Replace.Links? = nil
    ) async throws(Okta.Failure) -> Okta.EventHook {
        try await self.contract.api.v1.eventHooks.replace(
            eventHookId: self.eventHookId,
            OktaContracts3.Api.V1.EventHooks.Request.Replace(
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

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.eventHooks.delete(eventHookId: self.eventHookId) }
}
