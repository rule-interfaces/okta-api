public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts2.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeviceAssurances: DeviceAssurances.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Okta.Failure) -> [OktaContracts2.Api.V1.DeviceAssurances.Reply.List]
            func create(_ request: OktaContracts2.Api.V1.DeviceAssurances.Request.CreateBody) async throws(Okta.Failure) -> OktaContracts2.Api.V1.DeviceAssurances.Reply.Create
            func get(deviceAssuranceId: String) async throws(Okta.Failure) -> OktaContracts2.Api.V1.DeviceAssurances.Reply.Get
            func replace(
                deviceAssuranceId: String,
                _ request: OktaContracts2.Api.V1.DeviceAssurances.Request.ReplaceBody
            ) async throws(Okta.Failure) -> OktaContracts2.Api.V1.DeviceAssurances.Reply.Replace
            func delete(deviceAssuranceId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts2.Api.V1.DeviceAssurances: HTTP.Interface {}

extension OktaContracts2.Api.V1.DeviceAssurances.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/device-assurances"
    }
}

extension OktaContracts2.Api.V1.DeviceAssurances.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/device-assurances"
        HTTP.Body.json(OktaContracts2.Api.V1.DeviceAssurances.Request.CreateBody.self)
    }
}

extension OktaContracts2.Api.V1.DeviceAssurances.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/device-assurances"
        \.deviceAssuranceId
    }
}

extension OktaContracts2.Api.V1.DeviceAssurances.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/device-assurances"
        \.deviceAssuranceId
        HTTP.Body.json(OktaContracts2.Api.V1.DeviceAssurances.Request.ReplaceBody.self)
    }
}

extension OktaContracts2.Api.V1.DeviceAssurances.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/device-assurances"
        \.deviceAssuranceId
    }
}

extension OktaContracts2.Api.V1.DeviceAssurances {
    public enum Request {}
}

extension OktaContracts2.Api.V1.DeviceAssurances.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case deviceAssuranceWindowsPlatform(Okta.DeviceAssuranceWindowsPlatform)
        indirect case deviceAssuranceMacOsPlatform(Okta.DeviceAssuranceMacOSPlatform)
        indirect case deviceAssuranceChromeOsPlatform(Okta.DeviceAssuranceChromeOSPlatform)
        indirect case deviceAssuranceIosPlatform(Okta.DeviceAssuranceIOSPlatform)
        indirect case deviceAssuranceAndroidPlatform(Okta.DeviceAssuranceAndroidPlatform)
        case other(JSON)
    }
}

extension OktaContracts2.Api.V1.DeviceAssurances.Request {
    public enum ReplaceBody: Hashable, Sendable, JSON.Coded {
        indirect case deviceAssuranceWindowsPlatform(Okta.DeviceAssuranceWindowsPlatform)
        indirect case deviceAssuranceMacOsPlatform(Okta.DeviceAssuranceMacOSPlatform)
        indirect case deviceAssuranceChromeOsPlatform(Okta.DeviceAssuranceChromeOSPlatform)
        indirect case deviceAssuranceIosPlatform(Okta.DeviceAssuranceIOSPlatform)
        indirect case deviceAssuranceAndroidPlatform(Okta.DeviceAssuranceAndroidPlatform)
        case other(JSON)
    }
}

extension OktaContracts2.Api.V1.DeviceAssurances {
    public enum Reply {}
}

extension OktaContracts2.Api.V1.DeviceAssurances.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case deviceAssuranceWindowsPlatform(Okta.DeviceAssuranceWindowsPlatform)
        indirect case deviceAssuranceMacOsPlatform(Okta.DeviceAssuranceMacOSPlatform)
        indirect case deviceAssuranceChromeOsPlatform(Okta.DeviceAssuranceChromeOSPlatform)
        indirect case deviceAssuranceIosPlatform(Okta.DeviceAssuranceIOSPlatform)
        indirect case deviceAssuranceAndroidPlatform(Okta.DeviceAssuranceAndroidPlatform)
        case other(JSON)
    }
}

extension OktaContracts2.Api.V1.DeviceAssurances.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case deviceAssuranceWindowsPlatform(Okta.DeviceAssuranceWindowsPlatform)
        indirect case deviceAssuranceMacOsPlatform(Okta.DeviceAssuranceMacOSPlatform)
        indirect case deviceAssuranceChromeOsPlatform(Okta.DeviceAssuranceChromeOSPlatform)
        indirect case deviceAssuranceIosPlatform(Okta.DeviceAssuranceIOSPlatform)
        indirect case deviceAssuranceAndroidPlatform(Okta.DeviceAssuranceAndroidPlatform)
        case other(JSON)
    }
}

extension OktaContracts2.Api.V1.DeviceAssurances.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case deviceAssuranceWindowsPlatform(Okta.DeviceAssuranceWindowsPlatform)
        indirect case deviceAssuranceMacOsPlatform(Okta.DeviceAssuranceMacOSPlatform)
        indirect case deviceAssuranceChromeOsPlatform(Okta.DeviceAssuranceChromeOSPlatform)
        indirect case deviceAssuranceIosPlatform(Okta.DeviceAssuranceIOSPlatform)
        indirect case deviceAssuranceAndroidPlatform(Okta.DeviceAssuranceAndroidPlatform)
        case other(JSON)
    }
}

extension OktaContracts2.Api.V1.DeviceAssurances.Reply {
    public enum Replace: Hashable, Sendable, JSON.Coded {
        indirect case deviceAssuranceWindowsPlatform(Okta.DeviceAssuranceWindowsPlatform)
        indirect case deviceAssuranceMacOsPlatform(Okta.DeviceAssuranceMacOSPlatform)
        indirect case deviceAssuranceChromeOsPlatform(Okta.DeviceAssuranceChromeOSPlatform)
        indirect case deviceAssuranceIosPlatform(Okta.DeviceAssuranceIOSPlatform)
        indirect case deviceAssuranceAndroidPlatform(Okta.DeviceAssuranceAndroidPlatform)
        case other(JSON)
    }
}

extension OktaContracts2.Api.V1.DeviceAssurances.Reply.List {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["platform"] == .string("WINDOWS") { return .deviceAssuranceWindowsPlatform(try Okta.DeviceAssuranceWindowsPlatform.coder.parse(json: json)) }
                if json.isObject && json["platform"] == .string("MACOS") { return .deviceAssuranceMacOsPlatform(try Okta.DeviceAssuranceMacOSPlatform.coder.parse(json: json)) }
                if json.isObject && json["platform"] == .string("CHROMEOS") { return .deviceAssuranceChromeOsPlatform(try Okta.DeviceAssuranceChromeOSPlatform.coder.parse(json: json)) }
                if json.isObject && json["platform"] == .string("IOS") { return .deviceAssuranceIosPlatform(try Okta.DeviceAssuranceIOSPlatform.coder.parse(json: json)) }
                if json.isObject && json["platform"] == .string("ANDROID") { return .deviceAssuranceAndroidPlatform(try Okta.DeviceAssuranceAndroidPlatform.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .deviceAssuranceWindowsPlatform(let value): try Okta.DeviceAssuranceWindowsPlatform.coder.json(value)
                case .deviceAssuranceMacOsPlatform(let value): try Okta.DeviceAssuranceMacOSPlatform.coder.json(value)
                case .deviceAssuranceChromeOsPlatform(let value): try Okta.DeviceAssuranceChromeOSPlatform.coder.json(value)
                case .deviceAssuranceIosPlatform(let value): try Okta.DeviceAssuranceIOSPlatform.coder.json(value)
                case .deviceAssuranceAndroidPlatform(let value): try Okta.DeviceAssuranceAndroidPlatform.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts2.Api.V1.DeviceAssurances.Request.CreateBody {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["platform"] == .string("WINDOWS") { return .deviceAssuranceWindowsPlatform(try Okta.DeviceAssuranceWindowsPlatform.coder.parse(json: json)) }
                if json.isObject && json["platform"] == .string("MACOS") { return .deviceAssuranceMacOsPlatform(try Okta.DeviceAssuranceMacOSPlatform.coder.parse(json: json)) }
                if json.isObject && json["platform"] == .string("CHROMEOS") { return .deviceAssuranceChromeOsPlatform(try Okta.DeviceAssuranceChromeOSPlatform.coder.parse(json: json)) }
                if json.isObject && json["platform"] == .string("IOS") { return .deviceAssuranceIosPlatform(try Okta.DeviceAssuranceIOSPlatform.coder.parse(json: json)) }
                if json.isObject && json["platform"] == .string("ANDROID") { return .deviceAssuranceAndroidPlatform(try Okta.DeviceAssuranceAndroidPlatform.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .deviceAssuranceWindowsPlatform(let value): try Okta.DeviceAssuranceWindowsPlatform.coder.json(value)
                case .deviceAssuranceMacOsPlatform(let value): try Okta.DeviceAssuranceMacOSPlatform.coder.json(value)
                case .deviceAssuranceChromeOsPlatform(let value): try Okta.DeviceAssuranceChromeOSPlatform.coder.json(value)
                case .deviceAssuranceIosPlatform(let value): try Okta.DeviceAssuranceIOSPlatform.coder.json(value)
                case .deviceAssuranceAndroidPlatform(let value): try Okta.DeviceAssuranceAndroidPlatform.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts2.Api.V1.DeviceAssurances.Reply.Create {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["platform"] == .string("WINDOWS") { return .deviceAssuranceWindowsPlatform(try Okta.DeviceAssuranceWindowsPlatform.coder.parse(json: json)) }
                if json.isObject && json["platform"] == .string("MACOS") { return .deviceAssuranceMacOsPlatform(try Okta.DeviceAssuranceMacOSPlatform.coder.parse(json: json)) }
                if json.isObject && json["platform"] == .string("CHROMEOS") { return .deviceAssuranceChromeOsPlatform(try Okta.DeviceAssuranceChromeOSPlatform.coder.parse(json: json)) }
                if json.isObject && json["platform"] == .string("IOS") { return .deviceAssuranceIosPlatform(try Okta.DeviceAssuranceIOSPlatform.coder.parse(json: json)) }
                if json.isObject && json["platform"] == .string("ANDROID") { return .deviceAssuranceAndroidPlatform(try Okta.DeviceAssuranceAndroidPlatform.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .deviceAssuranceWindowsPlatform(let value): try Okta.DeviceAssuranceWindowsPlatform.coder.json(value)
                case .deviceAssuranceMacOsPlatform(let value): try Okta.DeviceAssuranceMacOSPlatform.coder.json(value)
                case .deviceAssuranceChromeOsPlatform(let value): try Okta.DeviceAssuranceChromeOSPlatform.coder.json(value)
                case .deviceAssuranceIosPlatform(let value): try Okta.DeviceAssuranceIOSPlatform.coder.json(value)
                case .deviceAssuranceAndroidPlatform(let value): try Okta.DeviceAssuranceAndroidPlatform.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts2.Api.V1.DeviceAssurances.Reply.Get {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["platform"] == .string("WINDOWS") { return .deviceAssuranceWindowsPlatform(try Okta.DeviceAssuranceWindowsPlatform.coder.parse(json: json)) }
                if json.isObject && json["platform"] == .string("MACOS") { return .deviceAssuranceMacOsPlatform(try Okta.DeviceAssuranceMacOSPlatform.coder.parse(json: json)) }
                if json.isObject && json["platform"] == .string("CHROMEOS") { return .deviceAssuranceChromeOsPlatform(try Okta.DeviceAssuranceChromeOSPlatform.coder.parse(json: json)) }
                if json.isObject && json["platform"] == .string("IOS") { return .deviceAssuranceIosPlatform(try Okta.DeviceAssuranceIOSPlatform.coder.parse(json: json)) }
                if json.isObject && json["platform"] == .string("ANDROID") { return .deviceAssuranceAndroidPlatform(try Okta.DeviceAssuranceAndroidPlatform.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .deviceAssuranceWindowsPlatform(let value): try Okta.DeviceAssuranceWindowsPlatform.coder.json(value)
                case .deviceAssuranceMacOsPlatform(let value): try Okta.DeviceAssuranceMacOSPlatform.coder.json(value)
                case .deviceAssuranceChromeOsPlatform(let value): try Okta.DeviceAssuranceChromeOSPlatform.coder.json(value)
                case .deviceAssuranceIosPlatform(let value): try Okta.DeviceAssuranceIOSPlatform.coder.json(value)
                case .deviceAssuranceAndroidPlatform(let value): try Okta.DeviceAssuranceAndroidPlatform.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts2.Api.V1.DeviceAssurances.Request.ReplaceBody {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["platform"] == .string("WINDOWS") { return .deviceAssuranceWindowsPlatform(try Okta.DeviceAssuranceWindowsPlatform.coder.parse(json: json)) }
                if json.isObject && json["platform"] == .string("MACOS") { return .deviceAssuranceMacOsPlatform(try Okta.DeviceAssuranceMacOSPlatform.coder.parse(json: json)) }
                if json.isObject && json["platform"] == .string("CHROMEOS") { return .deviceAssuranceChromeOsPlatform(try Okta.DeviceAssuranceChromeOSPlatform.coder.parse(json: json)) }
                if json.isObject && json["platform"] == .string("IOS") { return .deviceAssuranceIosPlatform(try Okta.DeviceAssuranceIOSPlatform.coder.parse(json: json)) }
                if json.isObject && json["platform"] == .string("ANDROID") { return .deviceAssuranceAndroidPlatform(try Okta.DeviceAssuranceAndroidPlatform.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .deviceAssuranceWindowsPlatform(let value): try Okta.DeviceAssuranceWindowsPlatform.coder.json(value)
                case .deviceAssuranceMacOsPlatform(let value): try Okta.DeviceAssuranceMacOSPlatform.coder.json(value)
                case .deviceAssuranceChromeOsPlatform(let value): try Okta.DeviceAssuranceChromeOSPlatform.coder.json(value)
                case .deviceAssuranceIosPlatform(let value): try Okta.DeviceAssuranceIOSPlatform.coder.json(value)
                case .deviceAssuranceAndroidPlatform(let value): try Okta.DeviceAssuranceAndroidPlatform.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts2.Api.V1.DeviceAssurances.Reply.Replace {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["platform"] == .string("WINDOWS") { return .deviceAssuranceWindowsPlatform(try Okta.DeviceAssuranceWindowsPlatform.coder.parse(json: json)) }
                if json.isObject && json["platform"] == .string("MACOS") { return .deviceAssuranceMacOsPlatform(try Okta.DeviceAssuranceMacOSPlatform.coder.parse(json: json)) }
                if json.isObject && json["platform"] == .string("CHROMEOS") { return .deviceAssuranceChromeOsPlatform(try Okta.DeviceAssuranceChromeOSPlatform.coder.parse(json: json)) }
                if json.isObject && json["platform"] == .string("IOS") { return .deviceAssuranceIosPlatform(try Okta.DeviceAssuranceIOSPlatform.coder.parse(json: json)) }
                if json.isObject && json["platform"] == .string("ANDROID") { return .deviceAssuranceAndroidPlatform(try Okta.DeviceAssuranceAndroidPlatform.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .deviceAssuranceWindowsPlatform(let value): try Okta.DeviceAssuranceWindowsPlatform.coder.json(value)
                case .deviceAssuranceMacOsPlatform(let value): try Okta.DeviceAssuranceMacOSPlatform.coder.json(value)
                case .deviceAssuranceChromeOsPlatform(let value): try Okta.DeviceAssuranceChromeOSPlatform.coder.json(value)
                case .deviceAssuranceIosPlatform(let value): try Okta.DeviceAssuranceIOSPlatform.coder.json(value)
                case .deviceAssuranceAndroidPlatform(let value): try Okta.DeviceAssuranceAndroidPlatform.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
