public import HTTP
public import HTTP_Router_Reply
import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1.Org.Privacy.OktaSupport {
    public struct Extend: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Org.Privacy.OktaSupport {
    public var extend: Okta.Path.Api.V1.Org.Privacy.OktaSupport.Extend { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Org.Privacy.OktaSupport.Extend {
    public func callAsFunction() async throws(Okta.Failure) { _ = try await self.contract.api.v1.org.privacy.oktaSupport.extend() }

    public func reply() async throws(Okta.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> { try await self.contract.api.v1.org.privacy.oktaSupport.extend() }
}
