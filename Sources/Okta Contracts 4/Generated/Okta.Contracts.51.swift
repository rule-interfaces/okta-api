import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types

extension OktaContracts4.Api.V1.Org.Privacy.Aerial {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Revoke: Revoke.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: OktaContracts4.Api.V1.Org.Privacy.Aerial.Revoke.RequestValues.CallAsFunction) async throws(Okta.Failure) -> Okta.OrgAerialConsentRevoked
        }
    }
}

extension OktaContracts4.Api.V1.Org.Privacy.Aerial.Revoke: HTTP.Interface {}

extension OktaContracts4.Api.V1.Org.Privacy.Aerial.Revoke.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/org/privacy/aerial/revoke"
        HTTP.Body.json(OktaContracts4.Api.V1.Org.Privacy.Aerial.Revoke.RequestValues.CallAsFunction.self)
    }
}

extension OktaContracts4.Api.V1.Org.Privacy.Aerial.Revoke {
    public enum RequestValues {}
}

extension OktaContracts4.Api.V1.Org.Privacy.Aerial.Revoke.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String

        public init(accountId: String) {
            self.accountId = accountId
        }
    }
}
