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

extension OktaContracts4.Api.V1.Idps.Credentials.Keys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Generate: Generate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(idpId: String, _ query: OktaContracts4.Api.V1.Idps.Credentials.Keys.Generate.RequestValues.CallAsFunctionQuery) async throws(Okta.Failure) -> Okta.IdPKeyCredential
        }
    }
}

extension OktaContracts4.Api.V1.Idps.Credentials.Keys.Generate: HTTP.Interface {}

extension OktaContracts4.Api.V1.Idps.Credentials.Keys.Generate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/idps"
        \.idpId
        "credentials/keys/generate"
        HTTP.Query.form(OktaContracts4.Api.V1.Idps.Credentials.Keys.Generate.RequestValues.CallAsFunctionQuery.self)
    }
}

extension OktaContracts4.Api.V1.Idps.Credentials.Keys.Generate {
    public enum RequestValues {}
}

extension OktaContracts4.Api.V1.Idps.Credentials.Keys.Generate.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("validityYears")
        public var validityYears: Int32

        public init(validityYears: Int32) {
            self.validityYears = validityYears
        }
    }
}
