import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchemeApplicationCredentials: Hashable, Sendable, JSON.Coded {
        public var signing: Okta.ApplicationCredentialsSigning?
        @Named("userNameTemplate")
        public var userNameTemplate: Okta.ApplicationCredentialsUsernameTemplate?
        public var password: Okta.PasswordCredential?
        @Named("revealPassword")
        public var revealPassword: Bool?
        public var scheme: Okta.SchemeApplicationCredentials.Scheme?
        @Named("userName")
        public var userName: String?

        public init(
            signing: Okta.ApplicationCredentialsSigning? = nil,
            userNameTemplate: Okta.ApplicationCredentialsUsernameTemplate? = nil,
            password: Okta.PasswordCredential? = nil,
            revealPassword: Bool? = nil,
            scheme: Okta.SchemeApplicationCredentials.Scheme? = nil,
            userName: String? = nil
        ) {
            self.signing = signing
            self.userNameTemplate = userNameTemplate
            self.password = password
            self.revealPassword = revealPassword
            self.scheme = scheme
            self.userName = userName
        }
    }
}

extension Okta.SchemeApplicationCredentials.Scheme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADMIN_SETS_CREDENTIALS": .adminSetsCredentials
            case "EDIT_PASSWORD_ONLY": .editPasswordOnly
            case "EDIT_USERNAME_AND_PASSWORD": .editUsernameAndPassword
            case "EXTERNAL_PASSWORD_SYNC": .externalPasswordSync
            case "SHARED_USERNAME_AND_PASSWORD": .sharedUsernameAndPassword
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adminSetsCredentials: "ADMIN_SETS_CREDENTIALS"
        case .editPasswordOnly: "EDIT_PASSWORD_ONLY"
        case .editUsernameAndPassword: "EDIT_USERNAME_AND_PASSWORD"
        case .externalPasswordSync: "EXTERNAL_PASSWORD_SYNC"
        case .sharedUsernameAndPassword: "SHARED_USERNAME_AND_PASSWORD"
        case .other(let value): value
        }
    }
}

extension Okta.SchemeApplicationCredentials {
    public enum Scheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adminSetsCredentials
        case editPasswordOnly
        case editUsernameAndPassword
        case externalPasswordSync
        case sharedUsernameAndPassword
        case other(String)
    }
}
