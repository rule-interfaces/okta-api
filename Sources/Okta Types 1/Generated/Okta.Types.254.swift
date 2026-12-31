import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapabilitiesImportRulesUserCreateAndMatchObject: Hashable, Sendable, JSON.Coded {
        @Named("allowPartialMatch")
        public var allowPartialMatch: Bool?
        @Named("autoActivateNewUsers")
        public var autoActivateNewUsers: Bool?
        @Named("autoConfirmExactMatch")
        public var autoConfirmExactMatch: Bool?
        @Named("autoConfirmNewUsers")
        public var autoConfirmNewUsers: Bool?
        @Named("autoConfirmPartialMatch")
        public var autoConfirmPartialMatch: Bool?
        @Named("exactMatchCriteria")
        public var exactMatchCriteria: Okta.CapabilitiesImportRulesUserCreateAndMatchObject.ExactMatchCriteria?

        public init(
            allowPartialMatch: Bool? = nil,
            autoActivateNewUsers: Bool? = nil,
            autoConfirmExactMatch: Bool? = nil,
            autoConfirmNewUsers: Bool? = nil,
            autoConfirmPartialMatch: Bool? = nil,
            exactMatchCriteria: Okta.CapabilitiesImportRulesUserCreateAndMatchObject.ExactMatchCriteria? = nil
        ) {
            self.allowPartialMatch = allowPartialMatch
            self.autoActivateNewUsers = autoActivateNewUsers
            self.autoConfirmExactMatch = autoConfirmExactMatch
            self.autoConfirmNewUsers = autoConfirmNewUsers
            self.autoConfirmPartialMatch = autoConfirmPartialMatch
            self.exactMatchCriteria = exactMatchCriteria
        }
    }
}

extension Okta.CapabilitiesImportRulesUserCreateAndMatchObject.ExactMatchCriteria {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EMAIL": .email
            case "USERNAME": .username
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "EMAIL"
        case .username: "USERNAME"
        case .other(let value): value
        }
    }
}

extension Okta.CapabilitiesImportRulesUserCreateAndMatchObject {
    public enum ExactMatchCriteria: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case username
        case other(String)
    }
}
