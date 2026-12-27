import Coder_Macros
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

extension OktaContracts4.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OktaContracts4.Api.V1.Logs.Request.ListQuery) async throws(Okta.Failure) -> [Okta.LogEvent]
        }
    }
}

extension OktaContracts4.Api.V1.Logs: HTTP.Interface {}

extension OktaContracts4.Api.V1.Logs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/logs"
        HTTP.Query.form(OktaContracts4.Api.V1.Logs.Request.ListQuery.self)
    }
}

extension OktaContracts4.Api.V1.Logs {
    public enum Request {}
}

extension OktaContracts4.Api.V1.Logs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var since: String?
        public var until: String?
        public var after: String?
        public var filter: String?
        public var q: String?
        public var limit: Int64?
        @Named("sortOrder")
        public var sortOrder: OktaContracts4.Api.V1.Logs.Request.ListQuery.SortOrder?

        public init(
            since: String? = nil,
            until: String? = nil,
            after: String? = nil,
            filter: String? = nil,
            q: String? = nil,
            limit: Int64? = nil,
            sortOrder: OktaContracts4.Api.V1.Logs.Request.ListQuery.SortOrder? = nil
        ) {
            self.since = since
            self.until = until
            self.after = after
            self.filter = filter
            self.q = q
            self.limit = limit
            self.sortOrder = sortOrder
        }
    }
}

extension OktaContracts4.Api.V1.Logs.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension OktaContracts4.Api.V1.Logs.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending = "ASCENDING"
        case descending = "DESCENDING"
    }
}
