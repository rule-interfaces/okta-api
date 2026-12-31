import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserFactorCallProfile: Hashable, Sendable, JSON.Coded {
        @Named("phoneExtension")
        public var phoneExtension: String?
        @Named("phoneNumber")
        public var phoneNumber: String?

        public init(phoneExtension: String? = nil, phoneNumber: String? = nil) {
            self.phoneExtension = phoneExtension
            self.phoneNumber = phoneNumber
        }
    }
}
