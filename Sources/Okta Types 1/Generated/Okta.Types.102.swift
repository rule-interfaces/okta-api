public import Coder
import Coder_Macros
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserProfile: Hashable, Sendable, JSON.Coded {
        public var city: String?
        @Named("costCenter")
        public var costCenter: String?
        @Named("countryCode")
        public var countryCode: String?
        public var department: String?
        @Named("displayName")
        public var displayName: String?
        public var division: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        @Named("employeeNumber")
        public var employeeNumber: String?
        @Named("firstName")
        public var firstName: String?
        @Named("honorificPrefix")
        public var honorificPrefix: String?
        @Named("honorificSuffix")
        public var honorificSuffix: String?
        @Named("lastName")
        public var lastName: String?
        public var locale: String?
        public var login: String?
        public var manager: String?
        @Named("managerId")
        public var managerId: String?
        @Named("middleName")
        public var middleName: String?
        @Named("mobilePhone")
        public var mobilePhone: String?
        @Named("nickName")
        public var nickName: String?
        public var organization: String?
        @Named("postalAddress")
        public var postalAddress: String?
        @Named("preferredLanguage")
        public var preferredLanguage: String?
        @Named("primaryPhone")
        public var primaryPhone: String?
        @Named("profileUrl")
        public var profileUrl: String?
        @Named("secondEmail")
        public var secondEmail: Coder::Coder.Text<Email::Email.Address>?
        public var state: String?
        @Named("streetAddress")
        public var streetAddress: String?
        public var timezone: String?
        public var title: String?
        @Named("userType")
        public var userType: String?
        @Named("zipCode")
        public var zipCode: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            city: String? = nil,
            costCenter: String? = nil,
            countryCode: String? = nil,
            department: String? = nil,
            displayName: String? = nil,
            division: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            employeeNumber: String? = nil,
            firstName: String? = nil,
            honorificPrefix: String? = nil,
            honorificSuffix: String? = nil,
            lastName: String? = nil,
            locale: String? = nil,
            login: String? = nil,
            manager: String? = nil,
            managerId: String? = nil,
            middleName: String? = nil,
            mobilePhone: String? = nil,
            nickName: String? = nil,
            organization: String? = nil,
            postalAddress: String? = nil,
            preferredLanguage: String? = nil,
            primaryPhone: String? = nil,
            profileUrl: String? = nil,
            secondEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
            state: String? = nil,
            streetAddress: String? = nil,
            timezone: String? = nil,
            title: String? = nil,
            userType: String? = nil,
            zipCode: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.city = city
            self.costCenter = costCenter
            self.countryCode = countryCode
            self.department = department
            self.displayName = displayName
            self.division = division
            self.email = email
            self.employeeNumber = employeeNumber
            self.firstName = firstName
            self.honorificPrefix = honorificPrefix
            self.honorificSuffix = honorificSuffix
            self.lastName = lastName
            self.locale = locale
            self.login = login
            self.manager = manager
            self.managerId = managerId
            self.middleName = middleName
            self.mobilePhone = mobilePhone
            self.nickName = nickName
            self.organization = organization
            self.postalAddress = postalAddress
            self.preferredLanguage = preferredLanguage
            self.primaryPhone = primaryPhone
            self.profileUrl = profileUrl
            self.secondEmail = secondEmail
            self.state = state
            self.streetAddress = streetAddress
            self.timezone = timezone
            self.title = title
            self.userType = userType
            self.zipCode = zipCode
            self.additional = additional
        }
    }
}
