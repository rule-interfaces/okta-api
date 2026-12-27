import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurePasswordStoreApplicationSettingsApplication: Hashable, Sendable, JSON.Coded {
        @Named("passwordField")
        public var passwordField: String
        public var url: String
        @Named("usernameField")
        public var usernameField: String
        @Named("optionalField1")
        public var optionalField1: String?
        @Named("optionalField1Value")
        public var optionalField1Value: String?
        @Named("optionalField2")
        public var optionalField2: String?
        @Named("optionalField2Value")
        public var optionalField2Value: String?
        @Named("optionalField3")
        public var optionalField3: String?
        @Named("optionalField3Value")
        public var optionalField3Value: String?

        public init(
            passwordField: String,
            url: String,
            usernameField: String,
            optionalField1: String? = nil,
            optionalField1Value: String? = nil,
            optionalField2: String? = nil,
            optionalField2Value: String? = nil,
            optionalField3: String? = nil,
            optionalField3Value: String? = nil
        ) {
            self.passwordField = passwordField
            self.url = url
            self.usernameField = usernameField
            self.optionalField1 = optionalField1
            self.optionalField1Value = optionalField1Value
            self.optionalField2 = optionalField2
            self.optionalField2Value = optionalField2Value
            self.optionalField3 = optionalField3
            self.optionalField3Value = optionalField3Value
        }
    }
}
