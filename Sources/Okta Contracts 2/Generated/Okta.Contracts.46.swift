public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts2.Api.V1.Brands.Templates.Email.Customizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func get(brandId: String, templateName: String, customizationId: String) async throws(Okta.Failure) -> Okta.EmailPreview
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Preview: HTTP.Interface {}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Preview.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/brands"
        \.brandId
        "templates/email"
        \.templateName
        "customizations"
        \.customizationId
        "preview"
    }
}
