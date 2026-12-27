import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InlineHookRequestObject: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("ipAddress")
        public var ipAddress: String?
        public var method: String?
        public var url: Okta.InlineHookRequestObject.Url?

        public init(id: String? = nil, ipAddress: String? = nil, method: String? = nil, url: Okta.InlineHookRequestObject.Url? = nil) {
            self.id = id
            self.ipAddress = ipAddress
            self.method = method
            self.url = url
        }
    }
}

extension Okta.InlineHookRequestObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Url: Hashable, Sendable, JSON.Coded {
        public var value: String?

        public init(value: String? = nil) {
            self.value = value
        }
    }
}
