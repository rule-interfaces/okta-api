public import HTTP
public import HTTP_Router_Reply
import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1.Org.Privacy.OktaSupport {
    public struct Grant: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Org.Privacy.OktaSupport {
    public var grant: Okta.Path.Api.V1.Org.Privacy.OktaSupport.Grant { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Org.Privacy.OktaSupport.Grant {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func callAsFunction() async throws(Okta.Failure) { _ = try await self.contract.api.v1.org.privacy.oktaSupport.grant() }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func reply() async throws(Okta.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> { try await self.contract.api.v1.org.privacy.oktaSupport.grant() }
}
