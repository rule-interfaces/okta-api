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

extension OktaContracts3.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Devices: Devices.Interface, Sendable {
        public protocol Interface {
            var lifecycle: OktaContracts3.Api.V1.Devices.Lifecycle { get }
            var osAccounts: OktaContracts3.Api.V1.Devices.OsAccounts { get }
            var users: OktaContracts3.Api.V1.Devices.Users { get }
            func list(_ query: OktaContracts3.Api.V1.Devices.Request.ListQuery) async throws(Okta.Failure) -> [Okta.DeviceList]
            func get(deviceId: String) async throws(Okta.Failure) -> Okta.DeviceWithProviders
            func delete(deviceId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts3.Api.V1.Devices: HTTP.Interface {}

extension OktaContracts3.Api.V1.Devices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/devices"
        HTTP.Query.form(OktaContracts3.Api.V1.Devices.Request.ListQuery.self)
    }
}

extension OktaContracts3.Api.V1.Devices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/devices"
        \.deviceId
    }
}

extension OktaContracts3.Api.V1.Devices.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/devices"
        \.deviceId
    }
}

extension OktaContracts3.Api.V1.Devices {
    public enum Request {}
}

extension OktaContracts3.Api.V1.Devices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int64?
        public var search: String?
        public var expand: OktaContracts3.Api.V1.Devices.Request.ListQuery.Expand?

        public init(after: String? = nil, limit: Int64? = nil, search: String? = nil, expand: OktaContracts3.Api.V1.Devices.Request.ListQuery.Expand? = nil) {
            self.after = after
            self.limit = limit
            self.search = search
            self.expand = expand
        }
    }
}

extension OktaContracts3.Api.V1.Devices.Request.ListQuery.Expand {
    public var description: String { rawValue }
}

extension OktaContracts3.Api.V1.Devices.Request.ListQuery {
    public enum Expand: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case user
        case userSummary
    }
}
