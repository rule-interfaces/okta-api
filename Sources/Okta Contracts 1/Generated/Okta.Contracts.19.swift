import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types
public import Okta_Types_1

extension OktaContracts1.Api.V1.Apps.Credentials.Keys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Generate: Generate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(appId: String, _ query: OktaContracts1.Api.V1.Apps.Credentials.Keys.Generate.RequestValues.CallAsFunctionQuery) async throws(Okta.Failure) -> Okta.JsonWebKey
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Keys.Generate: HTTP.Interface {}

extension OktaContracts1.Api.V1.Apps.Credentials.Keys.Generate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/apps"
        \.appId
        "credentials/keys/generate"
        HTTP.Query.form(OktaContracts1.Api.V1.Apps.Credentials.Keys.Generate.RequestValues.CallAsFunctionQuery.self)
    }
}

extension OktaContracts1.Api.V1.Apps.Credentials.Keys.Generate {
    public enum RequestValues {}
}

extension OktaContracts1.Api.V1.Apps.Credentials.Keys.Generate.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("validityYears")
        public var validityYears: Int64

        public init(validityYears: Int64) {
            self.validityYears = validityYears
        }
    }
}
