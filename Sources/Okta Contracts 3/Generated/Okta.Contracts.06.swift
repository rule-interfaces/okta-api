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

extension OktaContracts3.Api.V1.Devices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OsAccounts: OsAccounts.Interface, Sendable {
        public protocol Interface {
            func list(deviceId: String, _ query: OktaContracts3.Api.V1.Devices.OsAccounts.Request.ListQuery) async throws(Okta.Failure) -> [OktaContracts3.Api.V1.Devices.OsAccounts.Reply.List]
            func get(
                deviceId: String,
                osAccountId: String,
                _ query: OktaContracts3.Api.V1.Devices.OsAccounts.Request.GetQuery
            ) async throws(Okta.Failure) -> OktaContracts3.Api.V1.Devices.OsAccounts.Reply.Get
        }
    }
}

extension OktaContracts3.Api.V1.Devices.OsAccounts: HTTP.Interface {}

extension OktaContracts3.Api.V1.Devices.OsAccounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/devices"
        \.deviceId
        "os-accounts"
        HTTP.Query.form(OktaContracts3.Api.V1.Devices.OsAccounts.Request.ListQuery.self)
    }
}

extension OktaContracts3.Api.V1.Devices.OsAccounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/devices"
        \.deviceId
        "os-accounts"
        \.osAccountId
        HTTP.Query.form(OktaContracts3.Api.V1.Devices.OsAccounts.Request.GetQuery.self)
    }
}

extension OktaContracts3.Api.V1.Devices.OsAccounts {
    public enum Request {}
}

extension OktaContracts3.Api.V1.Devices.OsAccounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var expand: Okta.Joined<OktaContracts3.Api.V1.Devices.OsAccounts.Request.ListQuery.Expand>?

        public init(expand: Okta.Joined<OktaContracts3.Api.V1.Devices.OsAccounts.Request.ListQuery.Expand>? = nil) {
            self.expand = expand
        }
    }
}

extension OktaContracts3.Api.V1.Devices.OsAccounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: Okta.Joined<OktaContracts3.Api.V1.Devices.OsAccounts.Request.GetQuery.Expand>?

        public init(expand: Okta.Joined<OktaContracts3.Api.V1.Devices.OsAccounts.Request.GetQuery.Expand>? = nil) {
            self.expand = expand
        }
    }
}

extension OktaContracts3.Api.V1.Devices.OsAccounts {
    public enum Reply {}
}

extension OktaContracts3.Api.V1.Devices.OsAccounts.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case osAccountWindows(Okta.OSAccountWindows)
        indirect case osAccountMacOs(Okta.OSAccountMacOS)
        case other(JSON)
    }
}

extension OktaContracts3.Api.V1.Devices.OsAccounts.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case osAccountWindows(Okta.OSAccountWindows)
        indirect case osAccountMacOs(Okta.OSAccountMacOS)
        case other(JSON)
    }
}

extension OktaContracts3.Api.V1.Devices.OsAccounts.Request.ListQuery.Expand {
    public var description: String { rawValue }
}

extension OktaContracts3.Api.V1.Devices.OsAccounts.Request.ListQuery {
    public enum Expand: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case users
        case accountLinkedEnrollments = "account_linked_enrollments"
    }
}

extension OktaContracts3.Api.V1.Devices.OsAccounts.Reply.List {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["platform"] == .string("WINDOWS") { return .osAccountWindows(try Okta.OSAccountWindows.coder.parse(json: json)) }
                if json.isObject && json["platform"] == .string("MACOS") { return .osAccountMacOs(try Okta.OSAccountMacOS.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .osAccountWindows(let value): try Okta.OSAccountWindows.coder.json(value)
                case .osAccountMacOs(let value): try Okta.OSAccountMacOS.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts3.Api.V1.Devices.OsAccounts.Request.GetQuery.Expand {
    public var description: String { rawValue }
}

extension OktaContracts3.Api.V1.Devices.OsAccounts.Request.GetQuery {
    public enum Expand: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case users
        case accountLinkedEnrollments = "account_linked_enrollments"
    }
}

extension OktaContracts3.Api.V1.Devices.OsAccounts.Reply.Get {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["platform"] == .string("WINDOWS") { return .osAccountWindows(try Okta.OSAccountWindows.coder.parse(json: json)) }
                if json.isObject && json["platform"] == .string("MACOS") { return .osAccountMacOs(try Okta.OSAccountMacOS.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .osAccountWindows(let value): try Okta.OSAccountWindows.coder.json(value)
                case .osAccountMacOs(let value): try Okta.OSAccountMacOS.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
