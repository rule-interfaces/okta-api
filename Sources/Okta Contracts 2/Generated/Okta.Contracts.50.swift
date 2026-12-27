public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension OktaContracts2.Api.V1.Brands.Templates.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(brandId: String, templateName: String) async throws(Okta.Failure) -> Okta.EmailSettingsResponse
            func replace(brandId: String, templateName: String, _ request: OktaContracts2.Api.V1.Brands.Templates.Email.Settings.Request.Replace) async throws(Okta.Failure) -> Okta.EmailSettings
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Settings: HTTP.Interface {}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/brands"
        \.brandId
        "templates/email"
        \.templateName
        "settings"
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/brands"
        \.brandId
        "templates/email"
        \.templateName
        "settings"
        HTTP.Body.json(OktaContracts2.Api.V1.Brands.Templates.Email.Settings.Request.Replace.self)
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Settings {
    public enum Request {}
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var recipients: OktaContracts2.Api.V1.Brands.Templates.Email.Settings.Request.Replace.Recipients

        public init(recipients: OktaContracts2.Api.V1.Brands.Templates.Email.Settings.Request.Replace.Recipients) {
            self.recipients = recipients
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Settings.Request.Replace.Recipients {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_USERS": .allUsers
            case "ADMINS_ONLY": .adminsOnly
            case "NO_USERS": .noUsers
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allUsers: "ALL_USERS"
        case .adminsOnly: "ADMINS_ONLY"
        case .noUsers: "NO_USERS"
        case .other(let value): value
        }
    }
}

extension OktaContracts2.Api.V1.Brands.Templates.Email.Settings.Request.Replace {
    public enum Recipients: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allUsers
        case adminsOnly
        case noUsers
        case other(String)
    }
}
