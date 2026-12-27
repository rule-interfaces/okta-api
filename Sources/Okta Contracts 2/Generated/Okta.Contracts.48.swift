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
public import Okta_Types_2

extension OktaContracts2.Api.V1.Brands.Templates.Email.DefaultContent {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func get(
                brandId: String,
                templateName: String,
                _ query: OktaContracts2.Api.V1.Brands.Templates.Email.DefaultContent.Preview.Request.GetQuery
            ) async throws(Okta.Failure) -> Okta.EmailPreview
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.DefaultContent.Preview: HTTP.Interface {}

extension OktaContracts2.Api.V1.Brands.Templates.Email.DefaultContent.Preview.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/brands"
        \.brandId
        "templates/email"
        \.templateName
        "default-content/preview"
        HTTP.Query.form(OktaContracts2.Api.V1.Brands.Templates.Email.DefaultContent.Preview.Request.GetQuery.self)
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.DefaultContent.Preview {
    public enum Request {}
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.DefaultContent.Preview.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var language: String?

        public init(language: String? = nil) {
            self.language = language
        }
    }
}
