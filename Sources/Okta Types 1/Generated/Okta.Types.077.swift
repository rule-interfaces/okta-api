public import Coder
import Coder_Macros
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgCreationAdmin: Hashable, Sendable, JSON.Coded {
        public var profile: Okta.OrgCreationAdmin.Profile
        public var credentials: Okta.OrgCreationAdmin.Credentials?

        public init(profile: Okta.OrgCreationAdmin.Profile, credentials: Okta.OrgCreationAdmin.Credentials? = nil) {
            self.profile = profile
            self.credentials = credentials
        }
    }
}

extension Okta.OrgCreationAdmin.Credentials {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Password: Hashable, Sendable, JSON.Coded {
        public var value: String?

        public init(value: String? = nil) {
            self.value = value
        }
    }
}

extension Okta.OrgCreationAdmin {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Credentials: Hashable, Sendable, JSON.Coded {
        public var password: Okta.OrgCreationAdmin.Credentials.Password?
        public var recoveryQuestion: Okta.RecoveryQuestionCredential?

        public init(password: Okta.OrgCreationAdmin.Credentials.Password? = nil, recoveryQuestion: Okta.RecoveryQuestionCredential? = nil) {
            self.password = password
            self.recoveryQuestion = recoveryQuestion
        }
    }
}

extension Okta.OrgCreationAdmin {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Profile: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var login: String
        @Named("firstName")
        public var firstName: String?
        @Named("lastName")
        public var lastName: String?
        @Rest
        public var additional: [String: JSON]

        public init(email: Coder::Coder.Text<Email::Email.Address>, login: String, firstName: String? = nil, lastName: String? = nil, additional: [String: JSON] = [:]) {
            self.email = email
            self.login = login
            self.firstName = firstName
            self.lastName = lastName
            self.additional = additional
        }
    }
}
