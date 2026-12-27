public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupOwner: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("originId")
        public var originId: String?
        @Named("originType")
        public var originType: Okta.GroupOwner.OriginType?
        public var resolved: Bool?
        public var type: Okta.GroupOwner.TypeValue?

        public init(
            displayName: String? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            originId: String? = nil,
            originType: Okta.GroupOwner.OriginType? = nil,
            resolved: Bool? = nil,
            type: Okta.GroupOwner.TypeValue? = nil
        ) {
            self.displayName = displayName
            self.id = id
            self.lastUpdated = lastUpdated
            self.originId = originId
            self.originType = originType
            self.resolved = resolved
            self.type = type
        }
    }
}

extension Okta.GroupOwner.OriginType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPLICATION": .application
            case "OKTA_DIRECTORY": .oktaDirectory
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .application: "APPLICATION"
        case .oktaDirectory: "OKTA_DIRECTORY"
        case .other(let value): value
        }
    }
}

extension Okta.GroupOwner.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GROUP": .group
            case "USER": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .group: "GROUP"
        case .user: "USER"
        case .other(let value): value
        }
    }
}

extension Okta.GroupOwner {
    public enum OriginType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case application
        case oktaDirectory
        case other(String)
    }
}

extension Okta.GroupOwner {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case group
        case user
        case other(String)
    }
}
