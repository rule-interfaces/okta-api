import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DevicePostureCheck: Hashable, Sendable, JSON.Coded {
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
        public var mappingType: Okta.DevicePostureCheck.MappingType?
        public var name: String?
        public var platform: Okta.DevicePostureCheck.Platform?
        public var query: String?
        @Named("remediationSettings")
        public var remediationSettings: Okta.DevicePostureChecksRemediationSettings?
        public var type: Okta.DevicePostureCheck.TypeValue?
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
            mappingType: Okta.DevicePostureCheck.MappingType? = nil,
            name: String? = nil,
            platform: Okta.DevicePostureCheck.Platform? = nil,
            query: String? = nil,
            remediationSettings: Okta.DevicePostureChecksRemediationSettings? = nil,
            type: Okta.DevicePostureCheck.TypeValue? = nil,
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

extension Okta.DevicePostureCheck.MappingType {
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

extension Okta.DevicePostureCheck.Platform {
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

extension Okta.DevicePostureCheck.TypeValue {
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

extension Okta.DevicePostureCheck {
    public enum MappingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checkbox
        case textbox
        case other(String)
    }
}

extension Okta.DevicePostureCheck {
    public enum Platform: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case macos
        case windows
        case other(String)
    }
}

extension Okta.DevicePostureCheck {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case builtin
        case custom
        case other(String)
    }
}
