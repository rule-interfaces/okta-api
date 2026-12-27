import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppUserCredentials: Hashable, Sendable, JSON.Coded {
        public var password: Okta.AppUserPasswordCredential?
        @Named("userName")
        public var userName: String?

        public init(password: Okta.AppUserPasswordCredential? = nil, userName: String? = nil) {
            self.password = password
            self.userName = userName
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AAGUIDAuthenticatorCharacteristics: Hashable, Sendable, JSON.Coded {
        @Named("fipsCompliant")
        public var fipsCompliant: Bool?
        @Named("hardwareProtected")
        public var hardwareProtected: Bool?
        @Named("platformAttached")
        public var platformAttached: Bool?

        public init(fipsCompliant: Bool? = nil, hardwareProtected: Bool? = nil, platformAttached: Bool? = nil) {
            self.fipsCompliant = fipsCompliant
            self.hardwareProtected = hardwareProtected
            self.platformAttached = platformAttached
        }
    }
}
