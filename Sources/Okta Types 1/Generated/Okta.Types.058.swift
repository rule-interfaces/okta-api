public import Coder
import Coder_Macros
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentitySourceUserProfileForUpsert: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>?
        @Named("firstName")
        public var firstName: String?
        @Named("homeAddress")
        public var homeAddress: String?
        @Named("lastName")
        public var lastName: String?
        @Named("mobilePhone")
        public var mobilePhone: String?
        @Named("secondEmail")
        public var secondEmail: Coder::Coder.Text<Email::Email.Address>?
        @Named("userName")
        public var userName: String?

        public init(
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            firstName: String? = nil,
            homeAddress: String? = nil,
            lastName: String? = nil,
            mobilePhone: String? = nil,
            secondEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
            userName: String? = nil
        ) {
            self.email = email
            self.firstName = firstName
            self.homeAddress = homeAddress
            self.lastName = lastName
            self.mobilePhone = mobilePhone
            self.secondEmail = secondEmail
            self.userName = userName
        }
    }
}
