public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types
public import Okta_Types_1

extension OktaContracts2.Api.V1.Brands.Themes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logo: Logo.Interface, Sendable {
        public protocol Interface {
            func create(brandId: String, themeId: String, _ request: OktaContracts2.Api.V1.Brands.Themes.Logo.Request.Create) async throws(Okta.Failure) -> Okta.ImageUploadResponse
            func delete(brandId: String, themeId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Themes.Logo: HTTP.Interface {}

extension OktaContracts2.Api.V1.Brands.Themes.Logo.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/brands"
        \.brandId
        "themes"
        \.themeId
        "logo"
        HTTP.Body.multipart(OktaContracts2.Api.V1.Brands.Themes.Logo.Request.Create.self)
    }
}

extension OktaContracts2.Api.V1.Brands.Themes.Logo.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/brands"
        \.brandId
        "themes"
        \.themeId
        "logo"
    }
}

extension OktaContracts2.Api.V1.Brands.Themes.Logo {
    public enum Request {}
}

extension OktaContracts2.Api.V1.Brands.Themes.Logo.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File

        public init(file: HTTP.Body.Multipart.File) {
            self.file = file
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Themes.Logo.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension OktaContracts2.Api.V1.Brands.Themes.Logo.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}
