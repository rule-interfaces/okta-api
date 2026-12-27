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
    public struct Grant: Grant.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: OktaContracts4.Api.V1.Org.Privacy.Aerial.Grant.RequestValues.CallAsFunction) async throws(Okta.Failure) -> Okta.OrgAerialConsentDetails
        }
    }
}

extension OktaContracts4.Api.V1.Org.Privacy.Aerial.Grant: HTTP.Interface {}

extension OktaContracts4.Api.V1.Org.Privacy.Aerial.Grant.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/org/privacy/aerial/grant"
        HTTP.Body.json(OktaContracts4.Api.V1.Org.Privacy.Aerial.Grant.RequestValues.CallAsFunction.self)
    }
}

extension OktaContracts4.Api.V1.Org.Privacy.Aerial.Grant {
    public enum RequestValues {}
}

extension OktaContracts4.Api.V1.Org.Privacy.Aerial.Grant.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String

        public init(accountId: String) {
            self.accountId = accountId
        }
    }
}
