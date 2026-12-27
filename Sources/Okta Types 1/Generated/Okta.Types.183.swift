public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordImportRequestData: Hashable, Sendable, JSON.Coded {
        public var action: Okta.PasswordImportRequestData.Action?
        public var context: Okta.PasswordImportRequestData.Context?

        public init(action: Okta.PasswordImportRequestData.Action? = nil, context: Okta.PasswordImportRequestData.Context? = nil) {
            self.action = action
            self.context = context
        }
    }
}

extension Okta.PasswordImportRequestData.Context {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Credential: Hashable, Sendable, JSON.Coded {
        public var username: String?
        public var password: String?

        public init(username: String? = nil, password: String? = nil) {
            self.username = username
            self.password = password
        }
    }
}

extension Okta.PasswordImportRequestData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var credential: String?

        public init(credential: String? = nil) {
            self.credential = credential
        }
    }
}

extension Okta.PasswordImportRequestData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var request: Okta.InlineHookRequestObject?
        public var credential: Okta.PasswordImportRequestData.Context.Credential?

        public init(request: Okta.InlineHookRequestObject? = nil, credential: Okta.PasswordImportRequestData.Context.Credential? = nil) {
            self.request = request
            self.credential = credential
        }
    }
}
