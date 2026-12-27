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

extension OktaContracts2.Api.V1.Brands.Pages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Error: OktaContracts2.Api.V1.Brands.Pages.Error.Interface, Sendable {
        public protocol Interface {
            var customized: OktaContracts2.Api.V1.Brands.Pages.Error.Customized { get }
            var `default`: OktaContracts2.Api.V1.Brands.Pages.Error.Default { get }
            var preview: OktaContracts2.Api.V1.Brands.Pages.Error.Preview { get }
            func get(brandId: String, _ query: OktaContracts2.Api.V1.Brands.Pages.Error.Request.GetQuery) async throws(Okta.Failure) -> Okta.PageRoot
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.Error: HTTP.Interface {}

extension OktaContracts2.Api.V1.Brands.Pages.Error.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/brands"
        \.brandId
        "pages/error"
        HTTP.Query.form(OktaContracts2.Api.V1.Brands.Pages.Error.Request.GetQuery.self)
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.Error {
    public enum Request {}
}

extension OktaContracts2.Api.V1.Brands.Pages.Error.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: Okta.Joined<OktaContracts2.Api.V1.Brands.Pages.Error.Request.GetQuery.Expand>?

        public init(expand: Okta.Joined<OktaContracts2.Api.V1.Brands.Pages.Error.Request.GetQuery.Expand>? = nil) {
            self.expand = expand
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.Error.Request.GetQuery.Expand {
    public var description: String { rawValue }
}

extension OktaContracts2.Api.V1.Brands.Pages.Error.Request.GetQuery {
    public enum Expand: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case customized
        case customizedUrl
        case preview
        case previewUrl
    }
}
