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
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1

extension OktaContracts1.Api.V1.Apps.GroupPush {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mappings: Mappings.Interface, Sendable {
        public protocol Interface {
            func list(appId: String, _ query: OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request.ListQuery) async throws(Okta.Failure) -> [Okta.GroupPushMapping]
            func create(appId: String, _ request: OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request.Create) async throws(Okta.Failure) -> Okta.GroupPushMapping
            func get(appId: String, mappingId: String) async throws(Okta.Failure) -> Okta.GroupPushMapping
            func update(appId: String, mappingId: String, _ request: OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request.Update) async throws(Okta.Failure) -> Okta.GroupPushMapping
            func delete(appId: String, mappingId: String, _ query: OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request.DeleteQuery) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts1.Api.V1.Apps.GroupPush.Mappings: HTTP.Interface {}

extension OktaContracts1.Api.V1.Apps.GroupPush.Mappings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        "group-push/mappings"
        HTTP.Query.form(OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request.ListQuery.self)
    }
}

extension OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/apps"
        \.appId
        "group-push/mappings"
        HTTP.Body.json(OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request.Create.self)
    }
}

extension OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        "group-push/mappings"
        \.mappingId
    }
}

extension OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/apps"
        \.appId
        "group-push/mappings"
        \.mappingId
        HTTP.Body.json(OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request.Update.self)
    }
}

extension OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/apps"
        \.appId
        "group-push/mappings"
        \.mappingId
        HTTP.Query.form(OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request.DeleteQuery.self)
    }
}

extension OktaContracts1.Api.V1.Apps.GroupPush.Mappings {
    public enum Request {}
}

extension OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int32?
        @Named("lastUpdated")
        public var lastUpdated: String?
        @Named("sourceGroupId")
        public var sourceGroupId: String?
        public var status: OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request.ListQuery.Status?

        public init(
            after: String? = nil,
            limit: Int32? = nil,
            lastUpdated: String? = nil,
            sourceGroupId: String? = nil,
            status: OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request.ListQuery.Status? = nil
        ) {
            self.after = after
            self.limit = limit
            self.lastUpdated = lastUpdated
            self.sourceGroupId = sourceGroupId
            self.status = status
        }
    }
}

extension OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("sourceGroupId")
        public var sourceGroupId: String
        @Named("appConfig")
        public var appConfig: Okta.AppConfigActiveDirectory?
        public var status: OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request.Create.Status?
        @Named("targetGroupId")
        public var targetGroupId: String?
        @Named("targetGroupName")
        public var targetGroupName: String?

        public init(
            sourceGroupId: String,
            appConfig: Okta.AppConfigActiveDirectory? = nil,
            status: OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request.Create.Status? = nil,
            targetGroupId: String? = nil,
            targetGroupName: String? = nil
        ) {
            self.sourceGroupId = sourceGroupId
            self.appConfig = appConfig
            self.status = status
            self.targetGroupId = targetGroupId
            self.targetGroupName = targetGroupName
        }
    }
}

extension OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var status: OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request.Update.Status

        public init(status: OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request.Update.Status) {
            self.status = status
        }
    }
}

extension OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("deleteTargetGroup")
        public var deleteTargetGroup: Bool

        public init(deleteTargetGroup: Bool) {
            self.deleteTargetGroup = deleteTargetGroup
        }
    }
}

extension OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active = "ACTIVE"
        case error = "ERROR"
        case inactive = "INACTIVE"
    }
}

extension OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
