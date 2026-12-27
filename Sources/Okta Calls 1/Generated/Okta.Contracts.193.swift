public import Coder
public import IETF_RFC_3986
public import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.Ssf {
    public struct Stream: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Ssf {
    public var stream: Okta.Path.Api.V1.Ssf.Stream { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Ssf.Stream {
    public func get(streamId: String? = nil) async throws(Okta.Failure) -> OktaContracts5.Api.V1.Ssf.Stream.Reply.Get {
        try await self.contract.api.v1.ssf.stream.get(OktaContracts5.Api.V1.Ssf.Stream.Request.GetQuery(streamId: streamId))
    }

    public func create(
        delivery: Okta.StreamConfigurationDelivery,
        eventsRequested: [Coder::Coder.Text<IETF.RFC.`3986`.URI>],
        format: String? = nil
    ) async throws(Okta.Failure) -> Okta.StreamConfiguration {
        try await self.contract.api.v1.ssf.stream.create(OktaContracts5.Api.V1.Ssf.Stream.Request.Create(delivery: delivery, eventsRequested: eventsRequested, format: format))
    }

    public func replace(
        delivery: Okta.StreamConfigurationDelivery,
        eventsRequested: [Coder::Coder.Text<IETF.RFC.`3986`.URI>],
        aud: OktaContracts5.Api.V1.Ssf.Stream.Request.Replace.Aud? = nil,
        eventsDelivered: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
        eventsSupported: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
        format: String? = nil,
        iss: String? = nil,
        minVerificationInterval: Int64? = nil,
        streamId: String? = nil
    ) async throws(Okta.Failure) -> Okta.StreamConfiguration {
        try await self.contract.api.v1.ssf.stream.replace(
            OktaContracts5.Api.V1.Ssf.Stream.Request.Replace(
                delivery: delivery,
                eventsRequested: eventsRequested,
                aud: aud,
                eventsDelivered: eventsDelivered,
                eventsSupported: eventsSupported,
                format: format,
                iss: iss,
                minVerificationInterval: minVerificationInterval,
                streamId: streamId
            )
        )
    }

    public func update(
        delivery: Okta.StreamConfigurationDelivery,
        eventsRequested: [Coder::Coder.Text<IETF.RFC.`3986`.URI>],
        aud: OktaContracts5.Api.V1.Ssf.Stream.Request.Update.Aud? = nil,
        eventsDelivered: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
        eventsSupported: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
        format: String? = nil,
        iss: String? = nil,
        minVerificationInterval: Int64? = nil,
        streamId: String? = nil
    ) async throws(Okta.Failure) -> Okta.StreamConfiguration {
        try await self.contract.api.v1.ssf.stream.update(
            OktaContracts5.Api.V1.Ssf.Stream.Request.Update(
                delivery: delivery,
                eventsRequested: eventsRequested,
                aud: aud,
                eventsDelivered: eventsDelivered,
                eventsSupported: eventsSupported,
                format: format,
                iss: iss,
                minVerificationInterval: minVerificationInterval,
                streamId: streamId
            )
        )
    }

    public func delete(streamId: String? = nil) async throws(Okta.Failure) {
        try await self.contract.api.v1.ssf.stream.delete(OktaContracts5.Api.V1.Ssf.Stream.Request.DeleteQuery(streamId: streamId))
    }
}
