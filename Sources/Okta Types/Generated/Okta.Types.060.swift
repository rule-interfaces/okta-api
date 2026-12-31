public import JSON
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    public enum RegistrationInlineHookRequest: Hashable, Sendable, JSON.Coded {
        indirect case registrationInlineHookSsrData(Okta.RegistrationInlineHookSSRData)
        indirect case registrationInlineHookPpData(Okta.RegistrationInlineHookPPData)
        case other(JSON)
    }
}

extension Okta.RegistrationInlineHookRequest {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["requestType"] == .string("self.service.registration") {
                    return .registrationInlineHookSsrData(try Okta.RegistrationInlineHookSSRData.coder.parse(json: json))
                }
                if json.isObject && json["requestType"] == .string("progressive.profile") { return .registrationInlineHookPpData(try Okta.RegistrationInlineHookPPData.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .registrationInlineHookSsrData(let value): try Okta.RegistrationInlineHookSSRData.coder.json(value)
                case .registrationInlineHookPpData(let value): try Okta.RegistrationInlineHookPPData.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
