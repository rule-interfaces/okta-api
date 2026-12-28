import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserSchemaBaseProperties: Hashable, Sendable, JSON.Coded {
        public var city: Okta.UserSchemaAttribute?
        @Named("costCenter")
        public var costCenter: Okta.UserSchemaAttribute?
        @Named("countryCode")
        public var countryCode: Okta.UserSchemaAttribute?
        public var department: Okta.UserSchemaAttribute?
        @Named("displayName")
        public var displayName: Okta.UserSchemaAttribute?
        public var division: Okta.UserSchemaAttribute?
        public var email: Okta.UserSchemaAttribute?
        @Named("employeeNumber")
        public var employeeNumber: Okta.UserSchemaAttribute?
        @Named("firstName")
        public var firstName: Okta.UserSchemaAttribute?
        @Named("honorificPrefix")
        public var honorificPrefix: Okta.UserSchemaAttribute?
        @Named("honorificSuffix")
        public var honorificSuffix: Okta.UserSchemaAttribute?
        @Named("lastName")
        public var lastName: Okta.UserSchemaAttribute?
        public var locale: Okta.UserSchemaAttribute?
        public var login: Okta.UserSchemaAttribute?
        public var manager: Okta.UserSchemaAttribute?
        @Named("managerId")
        public var managerId: Okta.UserSchemaAttribute?
        @Named("middleName")
        public var middleName: Okta.UserSchemaAttribute?
        @Named("mobilePhone")
        public var mobilePhone: Okta.UserSchemaAttribute?
        @Named("nickName")
        public var nickName: Okta.UserSchemaAttribute?
        public var organization: Okta.UserSchemaAttribute?
        @Named("postalAddress")
        public var postalAddress: Okta.UserSchemaAttribute?
        @Named("preferredLanguage")
        public var preferredLanguage: Okta.UserSchemaAttribute?
        @Named("primaryPhone")
        public var primaryPhone: Okta.UserSchemaAttribute?
        @Named("profileUrl")
        public var profileUrl: Okta.UserSchemaAttribute?
        @Named("secondEmail")
        public var secondEmail: Okta.UserSchemaAttribute?
        public var state: Okta.UserSchemaAttribute?
        @Named("streetAddress")
        public var streetAddress: Okta.UserSchemaAttribute?
        public var timezone: Okta.UserSchemaAttribute?
        public var title: Okta.UserSchemaAttribute?
        @Named("userType")
        public var userType: Okta.UserSchemaAttribute?
        @Named("zipCode")
        public var zipCode: Okta.UserSchemaAttribute?

        @inline(never)
        public init(
            city: Okta.UserSchemaAttribute? = nil,
            costCenter: Okta.UserSchemaAttribute? = nil,
            countryCode: Okta.UserSchemaAttribute? = nil,
            department: Okta.UserSchemaAttribute? = nil,
            displayName: Okta.UserSchemaAttribute? = nil,
            division: Okta.UserSchemaAttribute? = nil,
            email: Okta.UserSchemaAttribute? = nil,
            employeeNumber: Okta.UserSchemaAttribute? = nil,
            firstName: Okta.UserSchemaAttribute? = nil,
            honorificPrefix: Okta.UserSchemaAttribute? = nil,
            honorificSuffix: Okta.UserSchemaAttribute? = nil,
            lastName: Okta.UserSchemaAttribute? = nil,
            locale: Okta.UserSchemaAttribute? = nil,
            login: Okta.UserSchemaAttribute? = nil,
            manager: Okta.UserSchemaAttribute? = nil,
            managerId: Okta.UserSchemaAttribute? = nil,
            middleName: Okta.UserSchemaAttribute? = nil,
            mobilePhone: Okta.UserSchemaAttribute? = nil,
            nickName: Okta.UserSchemaAttribute? = nil,
            organization: Okta.UserSchemaAttribute? = nil,
            postalAddress: Okta.UserSchemaAttribute? = nil,
            preferredLanguage: Okta.UserSchemaAttribute? = nil,
            primaryPhone: Okta.UserSchemaAttribute? = nil,
            profileUrl: Okta.UserSchemaAttribute? = nil,
            secondEmail: Okta.UserSchemaAttribute? = nil,
            state: Okta.UserSchemaAttribute? = nil,
            streetAddress: Okta.UserSchemaAttribute? = nil,
            timezone: Okta.UserSchemaAttribute? = nil,
            title: Okta.UserSchemaAttribute? = nil,
            userType: Okta.UserSchemaAttribute? = nil,
            zipCode: Okta.UserSchemaAttribute? = nil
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
        }
    }
}
