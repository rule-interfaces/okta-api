public import JSON
public import Okta_Types_1

extension Okta {
    public enum AppUserUpdateRequest: Hashable, Sendable, JSON.Coded {
        indirect case appUserCredentialsRequestPayload(Okta.AppUserCredentialsRequestPayload)
        indirect case appUserProfileRequestPayload(Okta.AppUserProfileRequestPayload)
        case other(JSON)
    }
}

extension Okta.AppUserUpdateRequest {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .appUserCredentialsRequestPayload(try Okta.AppUserCredentialsRequestPayload.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .appUserProfileRequestPayload(try Okta.AppUserProfileRequestPayload.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .appUserCredentialsRequestPayload(let value): try Okta.AppUserCredentialsRequestPayload.coder.json(value)
                case .appUserProfileRequestPayload(let value): try Okta.AppUserProfileRequestPayload.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
