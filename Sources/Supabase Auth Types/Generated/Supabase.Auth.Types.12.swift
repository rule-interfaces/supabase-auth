public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Supabase.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuthClient: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientName: String?
        public var clientSecret: String?
        public var clientType: Supabase.Auth.OAuthClient.ClientType?
        public var tokenEndpointAuthMethod: Supabase.Auth.OAuthClient.TokenEndpointAuthMethod?
        public var registrationType: Supabase.Auth.OAuthClient.RegistrationType?
        public var clientUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var logoUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var redirectUris: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var grantTypes: [Supabase.Auth.OAuthClient.GrantTypes]?
        public var responseTypes: [String]?
        public var scope: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            clientId: String? = nil,
            clientName: String? = nil,
            clientSecret: String? = nil,
            clientType: Supabase.Auth.OAuthClient.ClientType? = nil,
            tokenEndpointAuthMethod: Supabase.Auth.OAuthClient.TokenEndpointAuthMethod? = nil,
            registrationType: Supabase.Auth.OAuthClient.RegistrationType? = nil,
            clientUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            logoUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            redirectUris: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            grantTypes: [Supabase.Auth.OAuthClient.GrantTypes]? = nil,
            responseTypes: [String]? = nil,
            scope: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.clientId = clientId
            self.clientName = clientName
            self.clientSecret = clientSecret
            self.clientType = clientType
            self.tokenEndpointAuthMethod = tokenEndpointAuthMethod
            self.registrationType = registrationType
            self.clientUri = clientUri
            self.logoUri = logoUri
            self.redirectUris = redirectUris
            self.grantTypes = grantTypes
            self.responseTypes = responseTypes
            self.scope = scope
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Supabase.Auth.OAuthClient.ClientType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "confidential": .confidential
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .confidential: "confidential"
        case .other(let value): value
        }
    }
}

extension Supabase.Auth.OAuthClient.TokenEndpointAuthMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "client_secret_basic": .clientSecretBasic
            case "client_secret_post": .clientSecretPost
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .clientSecretBasic: "client_secret_basic"
        case .clientSecretPost: "client_secret_post"
        case .other(let value): value
        }
    }
}

extension Supabase.Auth.OAuthClient.RegistrationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dynamic": .dynamic
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dynamic: "dynamic"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension Supabase.Auth.OAuthClient.GrantTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authorization_code": .authorizationCode
            case "refresh_token": .refreshToken
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorizationCode: "authorization_code"
        case .refreshToken: "refresh_token"
        case .other(let value): value
        }
    }
}

extension Supabase.Auth.OAuthClient {
    public enum ClientType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case confidential
        case other(String)
    }
}

extension Supabase.Auth.OAuthClient {
    public enum TokenEndpointAuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case clientSecretBasic
        case clientSecretPost
        case other(String)
    }
}

extension Supabase.Auth.OAuthClient {
    public enum RegistrationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dynamic
        case manual
        case other(String)
    }
}

extension Supabase.Auth.OAuthClient {
    public enum GrantTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorizationCode
        case refreshToken
        case other(String)
    }
}
