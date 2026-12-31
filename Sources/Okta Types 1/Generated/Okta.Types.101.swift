import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResetPasswordToken: Hashable, Sendable, JSON.Coded {
        @Named("resetPasswordUrl")
        public var resetPasswordUrl: String?

        public init(resetPasswordUrl: String? = nil) {
            self.resetPasswordUrl = resetPasswordUrl
        }
    }
}
