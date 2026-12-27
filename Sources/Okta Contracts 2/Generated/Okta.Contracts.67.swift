import Coder_Macros
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension OktaContracts2.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DevicePostureChecks: DevicePostureChecks.Interface, Sendable {
        public protocol Interface {
            var `default`: OktaContracts2.Api.V1.DevicePostureChecks.Default { get }
            func list() async throws(Okta.Failure) -> [Okta.DevicePostureCheck]
            func create(_ request: OktaContracts2.Api.V1.DevicePostureChecks.Request.Create) async throws(Okta.Failure) -> Okta.DevicePostureCheck
            func get(postureCheckId: String) async throws(Okta.Failure) -> Okta.DevicePostureCheck
            func replace(postureCheckId: String, _ request: OktaContracts2.Api.V1.DevicePostureChecks.Request.Replace) async throws(Okta.Failure) -> Okta.DevicePostureCheck
            func delete(postureCheckId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts2.Api.V1.DevicePostureChecks: HTTP.Interface {}

extension OktaContracts2.Api.V1.DevicePostureChecks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/device-posture-checks"
    }
}

extension OktaContracts2.Api.V1.DevicePostureChecks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/device-posture-checks"
        HTTP.Body.json(OktaContracts2.Api.V1.DevicePostureChecks.Request.Create.self)
    }
}

extension OktaContracts2.Api.V1.DevicePostureChecks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/device-posture-checks/default")
        "api/v1/device-posture-checks"
        \.postureCheckId
    }
}

extension OktaContracts2.Api.V1.DevicePostureChecks.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/device-posture-checks"
        \.postureCheckId
        HTTP.Body.json(OktaContracts2.Api.V1.DevicePostureChecks.Request.Replace.self)
    }
}

extension OktaContracts2.Api.V1.DevicePostureChecks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/device-posture-checks"
        \.postureCheckId
    }
}

extension OktaContracts2.Api.V1.DevicePostureChecks {
    public enum Request {}
}

extension OktaContracts2.Api.V1.DevicePostureChecks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String?
        @Named("createdDate")
        public var createdDate: String?
        public var description: String?
        public var id: String?
        @Named("lastUpdate")
        public var lastUpdate: String?
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: String?
        @Named("mappingType")
        public var mappingType: OktaContracts2.Api.V1.DevicePostureChecks.Request.Create.MappingType?
        public var name: String?
        public var platform: OktaContracts2.Api.V1.DevicePostureChecks.Request.Create.Platform?
        public var query: String?
        @Named("remediationSettings")
        public var remediationSettings: Okta.DevicePostureChecksRemediationSettings?
        public var type: OktaContracts2.Api.V1.DevicePostureChecks.Request.Create.TypeValue?
        @Named("variableName")
        public var variableName: String?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            createdBy: String? = nil,
            createdDate: String? = nil,
            description: String? = nil,
            id: String? = nil,
            lastUpdate: String? = nil,
            lastUpdatedBy: String? = nil,
            mappingType: OktaContracts2.Api.V1.DevicePostureChecks.Request.Create.MappingType? = nil,
            name: String? = nil,
            platform: OktaContracts2.Api.V1.DevicePostureChecks.Request.Create.Platform? = nil,
            query: String? = nil,
            remediationSettings: Okta.DevicePostureChecksRemediationSettings? = nil,
            type: OktaContracts2.Api.V1.DevicePostureChecks.Request.Create.TypeValue? = nil,
            variableName: String? = nil,
            links: Okta.LinksSelf? = nil
        ) {
            self.createdBy = createdBy
            self.createdDate = createdDate
            self.description = description
            self.id = id
            self.lastUpdate = lastUpdate
            self.lastUpdatedBy = lastUpdatedBy
            self.mappingType = mappingType
            self.name = name
            self.platform = platform
            self.query = query
            self.remediationSettings = remediationSettings
            self.type = type
            self.variableName = variableName
            self.links = links
        }
    }
}

extension OktaContracts2.Api.V1.DevicePostureChecks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String?
        @Named("createdDate")
        public var createdDate: String?
        public var description: String?
        public var id: String?
        @Named("lastUpdate")
        public var lastUpdate: String?
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: String?
        @Named("mappingType")
        public var mappingType: OktaContracts2.Api.V1.DevicePostureChecks.Request.Replace.MappingType?
        public var name: String?
        public var platform: OktaContracts2.Api.V1.DevicePostureChecks.Request.Replace.Platform?
        public var query: String?
        @Named("remediationSettings")
        public var remediationSettings: Okta.DevicePostureChecksRemediationSettings?
        public var type: OktaContracts2.Api.V1.DevicePostureChecks.Request.Replace.TypeValue?
        @Named("variableName")
        public var variableName: String?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            createdBy: String? = nil,
            createdDate: String? = nil,
            description: String? = nil,
            id: String? = nil,
            lastUpdate: String? = nil,
            lastUpdatedBy: String? = nil,
            mappingType: OktaContracts2.Api.V1.DevicePostureChecks.Request.Replace.MappingType? = nil,
            name: String? = nil,
            platform: OktaContracts2.Api.V1.DevicePostureChecks.Request.Replace.Platform? = nil,
            query: String? = nil,
            remediationSettings: Okta.DevicePostureChecksRemediationSettings? = nil,
            type: OktaContracts2.Api.V1.DevicePostureChecks.Request.Replace.TypeValue? = nil,
            variableName: String? = nil,
            links: Okta.LinksSelf? = nil
        ) {
            self.createdBy = createdBy
            self.createdDate = createdDate
            self.description = description
            self.id = id
            self.lastUpdate = lastUpdate
            self.lastUpdatedBy = lastUpdatedBy
            self.mappingType = mappingType
            self.name = name
            self.platform = platform
            self.query = query
            self.remediationSettings = remediationSettings
            self.type = type
            self.variableName = variableName
            self.links = links
        }
    }
}

extension OktaContracts2.Api.V1.DevicePostureChecks.Request.Create.MappingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHECKBOX": .checkbox
            case "TEXTBOX": .textbox
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .checkbox: "CHECKBOX"
        case .textbox: "TEXTBOX"
        case .other(let value): value
        }
    }
}

extension OktaContracts2.Api.V1.DevicePostureChecks.Request.Create.Platform {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MACOS": .macos
            case "WINDOWS": .windows
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .macos: "MACOS"
        case .windows: "WINDOWS"
        case .other(let value): value
        }
    }
}

extension OktaContracts2.Api.V1.DevicePostureChecks.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUILTIN": .builtin
            case "CUSTOM": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .builtin: "BUILTIN"
        case .custom: "CUSTOM"
        case .other(let value): value
        }
    }
}

extension OktaContracts2.Api.V1.DevicePostureChecks.Request.Create {
    public enum MappingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checkbox
        case textbox
        case other(String)
    }
}

extension OktaContracts2.Api.V1.DevicePostureChecks.Request.Create {
    public enum Platform: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case macos
        case windows
        case other(String)
    }
}

extension OktaContracts2.Api.V1.DevicePostureChecks.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case builtin
        case custom
        case other(String)
    }
}

extension OktaContracts2.Api.V1.DevicePostureChecks.Request.Replace.MappingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHECKBOX": .checkbox
            case "TEXTBOX": .textbox
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .checkbox: "CHECKBOX"
        case .textbox: "TEXTBOX"
        case .other(let value): value
        }
    }
}

extension OktaContracts2.Api.V1.DevicePostureChecks.Request.Replace.Platform {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MACOS": .macos
            case "WINDOWS": .windows
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .macos: "MACOS"
        case .windows: "WINDOWS"
        case .other(let value): value
        }
    }
}

extension OktaContracts2.Api.V1.DevicePostureChecks.Request.Replace.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUILTIN": .builtin
            case "CUSTOM": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .builtin: "BUILTIN"
        case .custom: "CUSTOM"
        case .other(let value): value
        }
    }
}

extension OktaContracts2.Api.V1.DevicePostureChecks.Request.Replace {
    public enum MappingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checkbox
        case textbox
        case other(String)
    }
}

extension OktaContracts2.Api.V1.DevicePostureChecks.Request.Replace {
    public enum Platform: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case macos
        case windows
        case other(String)
    }
}

extension OktaContracts2.Api.V1.DevicePostureChecks.Request.Replace {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case builtin
        case custom
        case other(String)
    }
}
