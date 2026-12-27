public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts4.Api.V1.Policies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Simulate: Simulate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: OktaContracts4.Api.V1.Policies.Simulate.RequestValues.CallAsFunctionQuery,
                _ request: [Okta.SimulatePolicyBody]
            ) async throws(Okta.Failure) -> [Okta.SimulatePolicyEvaluations]
        }
    }
}

extension OktaContracts4.Api.V1.Policies.Simulate: HTTP.Interface {}

extension OktaContracts4.Api.V1.Policies.Simulate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/policies/simulate"
        HTTP.Query.form(OktaContracts4.Api.V1.Policies.Simulate.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json([Okta.SimulatePolicyBody].self)
    }
}

extension OktaContracts4.Api.V1.Policies.Simulate {
    public enum RequestValues {}
}

extension OktaContracts4.Api.V1.Policies.Simulate.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}
