public import JSON

extension Okta {
    public enum GroupProfile: Hashable, Sendable, JSON.Coded {
        indirect case oktaUserGroupProfile(Okta.OktaUserGroupProfile)
        indirect case oktaActiveDirectoryGroupProfile(Okta.OktaActiveDirectoryGroupProfile)
        case other(JSON)
    }
}

extension Okta.GroupProfile {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .oktaUserGroupProfile(try Okta.OktaUserGroupProfile.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .oktaActiveDirectoryGroupProfile(try Okta.OktaActiveDirectoryGroupProfile.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .oktaUserGroupProfile(let value): try Okta.OktaUserGroupProfile.coder.json(value)
                case .oktaActiveDirectoryGroupProfile(let value): try Okta.OktaActiveDirectoryGroupProfile.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
