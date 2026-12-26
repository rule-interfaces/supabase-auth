public import JSON
public import JSON_Macros

extension Supabase.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessTokenResponse: Hashable, Sendable, JSON.Coded {
        public var accessToken: String?
        public var refreshToken: String?
        public var tokenType: String?
        public var expiresIn: Int64?
        public var expiresAt: Int64?
        public var weakPassword: Supabase.Auth.AccessTokenResponse.WeakPassword?
        public var user: Supabase.Auth.User?

        public init(
            accessToken: String? = nil,
            refreshToken: String? = nil,
            tokenType: String? = nil,
            expiresIn: Int64? = nil,
            expiresAt: Int64? = nil,
            weakPassword: Supabase.Auth.AccessTokenResponse.WeakPassword? = nil,
            user: Supabase.Auth.User? = nil
        ) {
            self.accessToken = accessToken
            self.refreshToken = refreshToken
            self.tokenType = tokenType
            self.expiresIn = expiresIn
            self.expiresAt = expiresAt
            self.weakPassword = weakPassword
            self.user = user
        }
    }
}

extension Supabase.Auth.AccessTokenResponse.WeakPassword.Reasons {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "length": .length
            case "characters": .characters
            case "pwned": .pwned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .length: "length"
        case .characters: "characters"
        case .pwned: "pwned"
        case .other(let value): value
        }
    }
}

extension Supabase.Auth.AccessTokenResponse.WeakPassword {
    public enum Reasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case length
        case characters
        case pwned
        case other(String)
    }
}

extension Supabase.Auth.AccessTokenResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WeakPassword: Hashable, Sendable, JSON.Coded {
        public var reasons: [Supabase.Auth.AccessTokenResponse.WeakPassword.Reasons]?
        public var message: String?

        public init(reasons: [Supabase.Auth.AccessTokenResponse.WeakPassword.Reasons]? = nil, message: String? = nil) {
            self.reasons = reasons
            self.message = message
        }
    }
}
