public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Supabase_Auth_Types

extension SupabaseAuthContracts.API.Oauth.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Register: Register.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SupabaseAuthContracts.API.Oauth.Clients.Register.Request.Create) async throws(Supabase.Auth.Failure) -> Supabase.Auth.OAuthClient
        }
    }
}

extension SupabaseAuthContracts.API.Oauth.Clients.Register: HTTP.Interface {}

extension SupabaseAuthContracts.API.Oauth.Clients.Register.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/v1/oauth/clients/register"
        HTTP.Body.json(SupabaseAuthContracts.API.Oauth.Clients.Register.Request.Create.self)
    }
}

extension SupabaseAuthContracts.API.Oauth.Clients.Register {
    public enum Request {}
}

extension SupabaseAuthContracts.API.Oauth.Clients.Register.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var clientName: String
        public var redirectUris: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]
        public var clientUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var logoUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var clientType: SupabaseAuthContracts.API.Oauth.Clients.Register.Request.Create.ClientType?
        public var tokenEndpointAuthMethod: SupabaseAuthContracts.API.Oauth.Clients.Register.Request.Create.TokenEndpointAuthMethod?
        public var grantTypes: [SupabaseAuthContracts.API.Oauth.Clients.Register.Request.Create.GrantTypes]?
        public var responseTypes: [String]?
        public var scope: String?

        public init(
            clientName: String,
            redirectUris: [Coder::Coder.Text<IETF.RFC.`3986`.URI>],
            clientUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            logoUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            clientType: SupabaseAuthContracts.API.Oauth.Clients.Register.Request.Create.ClientType? = nil,
            tokenEndpointAuthMethod: SupabaseAuthContracts.API.Oauth.Clients.Register.Request.Create.TokenEndpointAuthMethod? = nil,
            grantTypes: [SupabaseAuthContracts.API.Oauth.Clients.Register.Request.Create.GrantTypes]? = nil,
            responseTypes: [String]? = nil,
            scope: String? = nil
        ) {
            self.clientName = clientName
            self.redirectUris = redirectUris
            self.clientUri = clientUri
            self.logoUri = logoUri
            self.clientType = clientType
            self.tokenEndpointAuthMethod = tokenEndpointAuthMethod
            self.grantTypes = grantTypes
            self.responseTypes = responseTypes
            self.scope = scope
        }
    }
}

extension SupabaseAuthContracts.API.Oauth.Clients.Register.Request.Create.ClientType {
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

extension SupabaseAuthContracts.API.Oauth.Clients.Register.Request.Create.TokenEndpointAuthMethod {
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

extension SupabaseAuthContracts.API.Oauth.Clients.Register.Request.Create.GrantTypes {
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

extension SupabaseAuthContracts.API.Oauth.Clients.Register.Request.Create {
    public enum ClientType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case confidential
        case other(String)
    }
}

extension SupabaseAuthContracts.API.Oauth.Clients.Register.Request.Create {
    public enum TokenEndpointAuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case clientSecretBasic
        case clientSecretPost
        case other(String)
    }
}

extension SupabaseAuthContracts.API.Oauth.Clients.Register.Request.Create {
    public enum GrantTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorizationCode
        case refreshToken
        case other(String)
    }
}
