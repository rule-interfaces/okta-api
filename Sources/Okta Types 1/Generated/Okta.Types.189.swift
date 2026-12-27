import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserImportRequestData: Hashable, Sendable, JSON.Coded {
        public var action: Okta.UserImportRequestData.Action?
        @Named("appUser")
        public var appUser: Okta.UserImportRequestData.AppUser?
        public var context: Okta.UserImportRequestData.Context?
        public var user: Okta.UserImportRequestData.User?

        public init(
            action: Okta.UserImportRequestData.Action? = nil,
            appUser: Okta.UserImportRequestData.AppUser? = nil,
            context: Okta.UserImportRequestData.Context? = nil,
            user: Okta.UserImportRequestData.User? = nil
        ) {
            self.action = action
            self.appUser = appUser
            self.context = context
            self.user = user
        }
    }
}

extension Okta.UserImportRequestData.Action.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATE_USER": .createUser
            case "LINK_USER": .linkUser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .createUser: "CREATE_USER"
        case .linkUser: "LINK_USER"
        case .other(let value): value
        }
    }
}

extension Okta.UserImportRequestData.Action {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case createUser
        case linkUser
        case other(String)
    }
}

extension Okta.UserImportRequestData.Context.Application.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension Okta.UserImportRequestData.Context.Application {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Okta.UserImportRequestData.Context {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Application: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var id: String?
        public var label: String?
        public var status: Okta.UserImportRequestData.Context.Application.Status?

        public init(name: String? = nil, id: String? = nil, label: String? = nil, status: Okta.UserImportRequestData.Context.Application.Status? = nil) {
            self.name = name
            self.id = id
            self.label = label
            self.status = status
        }
    }
}

extension Okta.UserImportRequestData.Context {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Job: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?

        public init(id: String? = nil, type: String? = nil) {
            self.id = id
            self.type = type
        }
    }
}

extension Okta.UserImportRequestData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var result: Okta.UserImportRequestData.Action.Result?

        public init(result: Okta.UserImportRequestData.Action.Result? = nil) {
            self.result = result
        }
    }
}

extension Okta.UserImportRequestData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppUser: Hashable, Sendable, JSON.Coded {
        public var profile: [String: String]?

        public init(profile: [String: String]? = nil) {
            self.profile = profile
        }
    }
}

extension Okta.UserImportRequestData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var conflicts: [String]?
        public var application: Okta.UserImportRequestData.Context.Application?
        public var job: Okta.UserImportRequestData.Context.Job?
        public var matches: [String]?
        public var policy: [String]?

        public init(
            conflicts: [String]? = nil,
            application: Okta.UserImportRequestData.Context.Application? = nil,
            job: Okta.UserImportRequestData.Context.Job? = nil,
            matches: [String]? = nil,
            policy: [String]? = nil
        ) {
            self.conflicts = conflicts
            self.application = application
            self.job = job
            self.matches = matches
            self.policy = policy
        }
    }
}

extension Okta.UserImportRequestData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var profile: [String: String]?

        public init(profile: [String: String]? = nil) {
            self.profile = profile
        }
    }
}
