public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrationInlineHookResponse: Hashable, Sendable, JSON.Coded {
        public var commands: [JSON]?

        public init(commands: [JSON]? = nil) {
            self.commands = commands
        }
    }
}
