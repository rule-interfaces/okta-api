import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Feature: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: String?
        public var name: String?
        public var stage: Okta.FeatureStage?
        public var status: Okta.Feature.Status?
        public var type: String?
        @Named("_links")
        public var links: Okta.Feature.Links?

        public init(
            description: String? = nil,
            id: String? = nil,
            name: String? = nil,
            stage: Okta.FeatureStage? = nil,
            status: Okta.Feature.Status? = nil,
            type: String? = nil,
            links: Okta.Feature.Links? = nil
        ) {
            self.description = description
            self.id = id
            self.name = name
            self.stage = stage
            self.status = status
            self.type = type
            self.links = links
        }
    }
}

extension Okta.Feature.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLED": .disabled
            case "ENABLED": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "DISABLED"
        case .enabled: "ENABLED"
        case .other(let value): value
        }
    }
}

extension Okta.Feature.Links {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dependents: Hashable, Sendable, JSON.Coded {
        public var href: String?

        public init(href: String? = nil) {
            self.href = href
        }
    }
}

extension Okta.Feature.Links {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dependencies: Hashable, Sendable, JSON.Coded {
        public var href: String?

        public init(href: String? = nil) {
            self.href = href
        }
    }
}

extension Okta.Feature {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension Okta.Feature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Okta.HrefObjectSelfLink?
        public var dependents: Okta.Feature.Links.Dependents?
        public var dependencies: Okta.Feature.Links.Dependencies?

        public init(self _self: Okta.HrefObjectSelfLink? = nil, dependents: Okta.Feature.Links.Dependents? = nil, dependencies: Okta.Feature.Links.Dependencies? = nil) {
            self.`self` = _self
            self.dependents = dependents
            self.dependencies = dependencies
        }
    }
}
