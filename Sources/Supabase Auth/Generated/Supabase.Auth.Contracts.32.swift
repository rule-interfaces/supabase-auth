public import Coder
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Supabase_Auth_Types

extension SupabaseAuthContracts.API.Admin.Oauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clients: Clients.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.ListQuery) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Admin.Oauth.Clients.Reply.List
            func create(_ request: SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Create) async throws(Supabase.Auth.Failure) -> Supabase.Auth.OAuthClient
            func get(clientId: String) async throws(Supabase.Auth.Failure) -> Supabase.Auth.OAuthClient
            func update(clientId: String, _ request: SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Update) async throws(Supabase.Auth.Failure) -> Supabase.Auth.OAuthClient
            func delete(clientId: String) async throws(Supabase.Auth.Failure)
            func regenerateSecret(clientId: String) async throws(Supabase.Auth.Failure) -> Supabase.Auth.OAuthClient
        }
    }
}

extension SupabaseAuthContracts.API.Admin.Oauth.Clients: HTTP.Interface {}

extension SupabaseAuthContracts.API.Admin.Oauth.Clients.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auth/v1/admin/oauth/clients"
        HTTP.Query.form(SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.ListQuery.self)
    }
}

extension SupabaseAuthContracts.API.Admin.Oauth.Clients.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/v1/admin/oauth/clients"
        HTTP.Body.json(SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Create.self)
    }
}

extension SupabaseAuthContracts.API.Admin.Oauth.Clients.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auth/v1/admin/oauth/clients"
        \.clientId
    }
}

extension SupabaseAuthContracts.API.Admin.Oauth.Clients.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "auth/v1/admin/oauth/clients"
        \.clientId
        HTTP.Body.json(SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Update.self)
    }
}

extension SupabaseAuthContracts.API.Admin.Oauth.Clients.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "auth/v1/admin/oauth/clients"
        \.clientId
    }
}

extension SupabaseAuthContracts.API.Admin.Oauth.Clients.RegenerateSecret: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/v1/admin/oauth/clients"
        \.clientId
        "regenerate_secret"
    }
}

extension SupabaseAuthContracts.API.Admin.Oauth.Clients {
    public enum Request {}
}

extension SupabaseAuthContracts.API.Admin.Oauth.Clients.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension SupabaseAuthContracts.API.Admin.Oauth.Clients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var clientName: String
        public var redirectUris: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]
        public var clientUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var logoUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var clientType: SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Create.ClientType?
        public var tokenEndpointAuthMethod: SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Create.TokenEndpointAuthMethod?
        public var grantTypes: [SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Create.GrantTypes]?
        public var responseTypes: [String]?
        public var scope: String?

        public init(
            clientName: String,
            redirectUris: [Coder::Coder.Text<IETF.RFC.`3986`.URI>],
            clientUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            logoUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            clientType: SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Create.ClientType? = nil,
            tokenEndpointAuthMethod: SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Create.TokenEndpointAuthMethod? = nil,
            grantTypes: [SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Create.GrantTypes]? = nil,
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

extension SupabaseAuthContracts.API.Admin.Oauth.Clients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var clientName: String?
        public var clientUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var logoUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var redirectUris: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var grantTypes: [SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Update.GrantTypes]?
        public var tokenEndpointAuthMethod: SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Update.TokenEndpointAuthMethod?

        public init(
            clientName: String? = nil,
            clientUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            logoUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            redirectUris: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            grantTypes: [SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Update.GrantTypes]? = nil,
            tokenEndpointAuthMethod: SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Update.TokenEndpointAuthMethod? = nil
        ) {
            self.clientName = clientName
            self.clientUri = clientUri
            self.logoUri = logoUri
            self.redirectUris = redirectUris
            self.grantTypes = grantTypes
            self.tokenEndpointAuthMethod = tokenEndpointAuthMethod
        }
    }
}

extension SupabaseAuthContracts.API.Admin.Oauth.Clients {
    public enum Reply {}
}

extension SupabaseAuthContracts.API.Admin.Oauth.Clients.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var clients: [Supabase.Auth.OAuthClient]?

        public init(clients: [Supabase.Auth.OAuthClient]? = nil) {
            self.clients = clients
        }
    }
}

extension SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Create.ClientType {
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

extension SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Create.TokenEndpointAuthMethod {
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

extension SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Create.GrantTypes {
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

extension SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Create {
    public enum ClientType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case confidential
        case other(String)
    }
}

extension SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Create {
    public enum TokenEndpointAuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case clientSecretBasic
        case clientSecretPost
        case other(String)
    }
}

extension SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Create {
    public enum GrantTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorizationCode
        case refreshToken
        case other(String)
    }
}

extension SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Update.GrantTypes {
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

extension SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Update.TokenEndpointAuthMethod {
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

extension SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Update {
    public enum GrantTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorizationCode
        case refreshToken
        case other(String)
    }
}

extension SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Update {
    public enum TokenEndpointAuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case clientSecretBasic
        case clientSecretPost
        case other(String)
    }
}
