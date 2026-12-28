import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogRequest: Hashable, Sendable, JSON.Coded {
        @Named("ipChain")
        public var ipChain: [Okta.LogIpAddress]?

        public init(ipChain: [Okta.LogIpAddress]? = nil) {
            self.ipChain = ipChain
        }
    }
}
