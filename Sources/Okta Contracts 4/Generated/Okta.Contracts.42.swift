import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types

extension OktaContracts4.Api.V1.Org.Factors.YubikeyToken {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.ListQuery) async throws(Okta.Failure) -> [Okta.UserFactorYubikeyOtpToken]
            func create(
                _ query: OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.CreateQuery,
                _ request: OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.Create
            ) async throws(Okta.Failure) -> Okta.UserFactorYubikeyOtpToken
            func get(tokenId: String) async throws(Okta.Failure) -> Okta.UserFactorYubikeyOtpToken
        }
    }
}

extension OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens: HTTP.Interface {}

extension OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/org/factors/yubikey_token/tokens"
        HTTP.Query.form(OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.ListQuery.self)
    }
}

extension OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/org/factors/yubikey_token/tokens"
        HTTP.Query.form(OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.CreateQuery.self)
        HTTP.Body.json(OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.Create.self)
    }
}

extension OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/org/factors/yubikey_token/tokens"
        \.tokenId
    }
}

extension OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens {
    public enum Request {}
}

extension OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var expand: String?
        public var filter: OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.ListQuery.Filter?
        @Named("forDownload")
        public var forDownload: Bool?
        public var limit: Int64?
        @Named("sortBy")
        public var sortBy: OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.ListQuery.SortBy?
        @Named("sortOrder")
        public var sortOrder: OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.ListQuery.SortOrder?

        public init(
            after: String? = nil,
            expand: String? = nil,
            filter: OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.ListQuery.Filter? = nil,
            forDownload: Bool? = nil,
            limit: Int64? = nil,
            sortBy: OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.ListQuery.SortBy? = nil,
            sortOrder: OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.ListQuery.SortOrder? = nil
        ) {
            self.after = after
            self.expand = expand
            self.filter = filter
            self.forDownload = forDownload
            self.limit = limit
            self.sortBy = sortBy
            self.sortOrder = sortOrder
        }
    }
}

extension OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var expand: String?
        public var filter: OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.CreateQuery.Filter?
        @Named("forDownload")
        public var forDownload: Bool?
        public var limit: Int64?
        @Named("sortBy")
        public var sortBy: OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.CreateQuery.SortBy?
        @Named("sortOrder")
        public var sortOrder: OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.CreateQuery.SortOrder?

        public init(
            after: String? = nil,
            expand: String? = nil,
            filter: OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.CreateQuery.Filter? = nil,
            forDownload: Bool? = nil,
            limit: Int64? = nil,
            sortBy: OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.CreateQuery.SortBy? = nil,
            sortOrder: OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.CreateQuery.SortOrder? = nil
        ) {
            self.after = after
            self.expand = expand
            self.filter = filter
            self.forDownload = forDownload
            self.limit = limit
            self.sortBy = sortBy
            self.sortOrder = sortOrder
        }
    }
}

extension OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("serialNumber")
        public var serialNumber: String?
        @Named("publicId")
        public var publicId: String?
        @Named("privateId")
        public var privateId: String?
        @Named("aesKey")
        public var aesKey: String?

        public init(serialNumber: String? = nil, publicId: String? = nil, privateId: String? = nil, aesKey: String? = nil) {
            self.serialNumber = serialNumber
            self.publicId = publicId
            self.privateId = privateId
            self.aesKey = aesKey
        }
    }
}

extension OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.ListQuery.Filter {
    public var description: String { rawValue }
}

extension OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.ListQuery {
    public enum Filter: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case profileEmail = "profile.email"
        case profileSerial = "profile.serial"
        case activated
        case userId = "user.id"
        case created
        case status
        case lastVerified
    }
}

extension OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case profileEmail = "profile.email"
        case profileSerial = "profile.serial"
        case activated
        case userId = "user.id"
        case created
        case status
        case lastVerified
    }
}

extension OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.CreateQuery.Filter {
    public var description: String { rawValue }
}

extension OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.CreateQuery.SortBy {
    public var description: String { rawValue }
}

extension OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.CreateQuery.SortOrder {
    public var description: String { rawValue }
}

extension OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.CreateQuery {
    public enum Filter: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case profileEmail = "profile.email"
        case profileSerial = "profile.serial"
        case activated
        case userId = "user.id"
        case created
        case status
        case lastVerified
    }
}

extension OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.CreateQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case profileEmail = "profile.email"
        case profileSerial = "profile.serial"
        case activated
        case userId = "user.id"
        case created
        case status
        case lastVerified
    }
}

extension OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Request.CreateQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}
