public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserFactorLinks: Hashable, Sendable, JSON.Coded {
        public var activate: Okta.HrefObject?
        public var cancel: Okta.HrefObject?
        public var deactivate: Okta.HrefObject?
        public var enroll: Okta.HrefObject?
        public var factor: Okta.HrefObject?
        public var poll: Okta.HrefObject?
        public var qrcode: Okta.HrefObject?
        public var question: Okta.HrefObject?
        public var resend: Okta.HrefObject?
        public var send: Okta.HrefObject?
        public var `self`: Okta.HrefObjectSelfLink?
        public var user: Okta.HrefObject?
        public var verify: Okta.HrefObject?

        @inline(never)
        public init(
            activate: Okta.HrefObject? = nil,
            cancel: Okta.HrefObject? = nil,
            deactivate: Okta.HrefObject? = nil,
            enroll: Okta.HrefObject? = nil,
            factor: Okta.HrefObject? = nil,
            poll: Okta.HrefObject? = nil,
            qrcode: Okta.HrefObject? = nil,
            question: Okta.HrefObject? = nil,
            resend: Okta.HrefObject? = nil,
            send: Okta.HrefObject? = nil,
            self _self: Okta.HrefObjectSelfLink? = nil,
            user: Okta.HrefObject? = nil,
            verify: Okta.HrefObject? = nil
        ) {
            self.activate = activate
            self.cancel = cancel
            self.deactivate = deactivate
            self.enroll = enroll
            self.factor = factor
            self.poll = poll
            self.qrcode = qrcode
            self.question = question
            self.resend = resend
            self.send = send
            self.`self` = _self
            self.user = user
            self.verify = verify
        }
    }
}
