public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogEvent: Hashable, Sendable, JSON.Coded {
        public var actor: Okta.LogActor?
        @Named("authenticationContext")
        public var authenticationContext: Okta.LogAuthenticationContext?
        public var client: Okta.LogClient?
        @Named("debugContext")
        public var debugContext: Okta.LogDebugContext?
        @Named("displayMessage")
        public var displayMessage: String?
        @Named("eventType")
        public var eventType: String?
        @Named("legacyEventType")
        public var legacyEventType: String?
        public var outcome: Okta.LogOutcome?
        public var published: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var request: Okta.LogRequest?
        @Named("securityContext")
        public var securityContext: Okta.LogSecurityContext?
        public var severity: Okta.LogEvent.Severity?
        public var target: [Okta.LogTarget]?
        public var transaction: Okta.LogTransaction?
        public var uuid: String?
        public var version: String?

        @inline(never)
        public init(
            actor: Okta.LogActor? = nil,
            authenticationContext: Okta.LogAuthenticationContext? = nil,
            client: Okta.LogClient? = nil,
            debugContext: Okta.LogDebugContext? = nil,
            displayMessage: String? = nil,
            eventType: String? = nil,
            legacyEventType: String? = nil,
            outcome: Okta.LogOutcome? = nil,
            published: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            request: Okta.LogRequest? = nil,
            securityContext: Okta.LogSecurityContext? = nil,
            severity: Okta.LogEvent.Severity? = nil,
            target: [Okta.LogTarget]? = nil,
            transaction: Okta.LogTransaction? = nil,
            uuid: String? = nil,
            version: String? = nil
        ) {
            self.actor = actor
            self.authenticationContext = authenticationContext
            self.client = client
            self.debugContext = debugContext
            self.displayMessage = displayMessage
            self.eventType = eventType
            self.legacyEventType = legacyEventType
            self.outcome = outcome
            self.published = published
            self.request = request
            self.securityContext = securityContext
            self.severity = severity
            self.target = target
            self.transaction = transaction
            self.uuid = uuid
            self.version = version
        }
    }
}

extension Okta.LogEvent.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEBUG": .debug
            case "ERROR": .error
            case "INFO": .info
            case "WARN": .warn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .debug: "DEBUG"
        case .error: "ERROR"
        case .info: "INFO"
        case .warn: "WARN"
        case .other(let value): value
        }
    }
}

extension Okta.LogEvent {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case debug
        case error
        case info
        case warn
        case other(String)
    }
}
