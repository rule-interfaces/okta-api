import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    public enum DeviceIntegrationsMetadata: Hashable, Sendable, JSON.Coded {
        indirect case chrome(Okta.DeviceIntegrationsMetadata.Chrome)
        indirect case workspaceOne(Okta.DeviceIntegrationsMetadata.WorkspaceOne)
        indirect case deviceIdp(Okta.DeviceIntegrationsMetadata.DeviceIdp)
        case other(JSON)
    }
}

extension Okta.DeviceIntegrationsMetadata.Chrome.TypeValue {
    public var description: String { rawValue }
}

extension Okta.DeviceIntegrationsMetadata.Chrome {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chrome = "CHROME"
    }
}

extension Okta.DeviceIntegrationsMetadata.WorkspaceOne.TypeValue {
    public var description: String { rawValue }
}

extension Okta.DeviceIntegrationsMetadata.WorkspaceOne {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case workspaceOne = "WORKSPACE_ONE"
    }
}

extension Okta.DeviceIntegrationsMetadata.DeviceIdp.TypeValue {
    public var description: String { rawValue }
}

extension Okta.DeviceIntegrationsMetadata.DeviceIdp {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceIdp = "DEVICE_IDP"
    }
}

extension Okta.DeviceIntegrationsMetadata {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("WORKSPACE_ONE") { return .workspaceOne(try Okta.DeviceIntegrationsMetadata.WorkspaceOne.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("CHROME") { return .chrome(try Okta.DeviceIntegrationsMetadata.Chrome.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("DEVICE_IDP") { return .deviceIdp(try Okta.DeviceIntegrationsMetadata.DeviceIdp.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chrome(let value): try Okta.DeviceIntegrationsMetadata.Chrome.coder.json(value)
                case .workspaceOne(let value): try Okta.DeviceIntegrationsMetadata.WorkspaceOne.coder.json(value)
                case .deviceIdp(let value): try Okta.DeviceIntegrationsMetadata.DeviceIdp.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Okta.DeviceIntegrationsMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Chrome: Hashable, Sendable, JSON.Coded {
        public let type: Okta.DeviceIntegrationsMetadata.Chrome.TypeValue
        @Named("serviceAccountName")
        public var serviceAccountName: String
        @Named("serviceAccountEmail")
        public var serviceAccountEmail: String

        public init(serviceAccountName: String, serviceAccountEmail: String) {
            self.serviceAccountName = serviceAccountName
            self.serviceAccountEmail = serviceAccountEmail
            self.type = .chrome
        }

        private init(type: Okta.DeviceIntegrationsMetadata.Chrome.TypeValue, serviceAccountName: String, serviceAccountEmail: String) {
            self.type = type
            self.serviceAccountName = serviceAccountName
            self.serviceAccountEmail = serviceAccountEmail
        }
    }
}

extension Okta.DeviceIntegrationsMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceOne: Hashable, Sendable, JSON.Coded {
        public let type: Okta.DeviceIntegrationsMetadata.WorkspaceOne.TypeValue
        public var provider: String
        @Named("enrollmentUrl")
        public var enrollmentUrl: String
        @Named("idpId")
        public var idpId: String

        public init(provider: String, enrollmentUrl: String, idpId: String) {
            self.provider = provider
            self.enrollmentUrl = enrollmentUrl
            self.idpId = idpId
            self.type = .workspaceOne
        }

        private init(type: Okta.DeviceIntegrationsMetadata.WorkspaceOne.TypeValue, provider: String, enrollmentUrl: String, idpId: String) {
            self.type = type
            self.provider = provider
            self.enrollmentUrl = enrollmentUrl
            self.idpId = idpId
        }
    }
}

extension Okta.DeviceIntegrationsMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceIdp: Hashable, Sendable, JSON.Coded {
        public let type: Okta.DeviceIntegrationsMetadata.DeviceIdp.TypeValue
        @Named("idpId")
        public var idpId: String

        public init(idpId: String) {
            self.idpId = idpId
            self.type = .deviceIdp
        }

        private init(type: Okta.DeviceIntegrationsMetadata.DeviceIdp.TypeValue, idpId: String) {
            self.type = type
            self.idpId = idpId
        }
    }
}
