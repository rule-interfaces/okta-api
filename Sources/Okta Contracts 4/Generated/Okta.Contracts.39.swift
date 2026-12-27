import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1

extension OktaContracts4.Api.V1.Org.Email.Bounces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RemoveList: RemoveList.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: OktaContracts4.Api.V1.Org.Email.Bounces.RemoveList.RequestValues.CallAsFunction) async throws(Okta.Failure) -> Okta.BouncesRemoveListResult
        }
    }
}

extension OktaContracts4.Api.V1.Org.Email.Bounces.RemoveList: HTTP.Interface {}

extension OktaContracts4.Api.V1.Org.Email.Bounces.RemoveList.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/org/email/bounces/remove-list"
        HTTP.Body.json(OktaContracts4.Api.V1.Org.Email.Bounces.RemoveList.RequestValues.CallAsFunction.self)
    }
}

extension OktaContracts4.Api.V1.Org.Email.Bounces.RemoveList {
    public enum RequestValues {}
}

extension OktaContracts4.Api.V1.Org.Email.Bounces.RemoveList.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("emailAddresses")
        public var emailAddresses: [String]?

        public init(emailAddresses: [String]? = nil) {
            self.emailAddresses = emailAddresses
        }
    }
}
