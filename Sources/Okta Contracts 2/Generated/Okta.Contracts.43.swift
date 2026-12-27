public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1

extension OktaContracts2.Api.V1.Brands.Pages.SignOut {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Customized: Customized.Interface, Sendable {
        public protocol Interface {
            func get(brandId: String) async throws(Okta.Failure) -> Okta.HostedPage
            func replace(brandId: String, _ request: OktaContracts2.Api.V1.Brands.Pages.SignOut.Customized.Request.Replace) async throws(Okta.Failure) -> Okta.HostedPage
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.SignOut.Customized: HTTP.Interface {}

extension OktaContracts2.Api.V1.Brands.Pages.SignOut.Customized.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/brands"
        \.brandId
        "pages/sign-out/customized"
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.SignOut.Customized.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/brands"
        \.brandId
        "pages/sign-out/customized"
        HTTP.Body.json(OktaContracts2.Api.V1.Brands.Pages.SignOut.Customized.Request.Replace.self)
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.SignOut.Customized {
    public enum Request {}
}

extension OktaContracts2.Api.V1.Brands.Pages.SignOut.Customized.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var type: OktaContracts2.Api.V1.Brands.Pages.SignOut.Customized.Request.Replace.TypeValue
        public var url: String?

        public init(type: OktaContracts2.Api.V1.Brands.Pages.SignOut.Customized.Request.Replace.TypeValue, url: String? = nil) {
            self.type = type
            self.url = url
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.SignOut.Customized.Request.Replace.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXTERNALLY_HOSTED": .externallyHosted
            case "OKTA_DEFAULT": .oktaDefault
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .externallyHosted: "EXTERNALLY_HOSTED"
        case .oktaDefault: "OKTA_DEFAULT"
        case .other(let value): value
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Pages.SignOut.Customized.Request.Replace {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case externallyHosted
        case oktaDefault
        case other(String)
    }
}
