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

extension SupabaseAuthContracts.API.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomProviders: CustomProviders.Interface, Sendable {
        public protocol Interface {
            func list(_ query: SupabaseAuthContracts.API.Admin.CustomProviders.Request.ListQuery) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Admin.CustomProviders.Reply.List
            func create(_ request: SupabaseAuthContracts.API.Admin.CustomProviders.Request.Create) async throws(Supabase.Auth.Failure) -> Supabase.Auth.CustomOAuthProvider
            func get(identifier: String) async throws(Supabase.Auth.Failure) -> Supabase.Auth.CustomOAuthProvider
            func update(identifier: String, _ request: SupabaseAuthContracts.API.Admin.CustomProviders.Request.Update) async throws(Supabase.Auth.Failure) -> Supabase.Auth.CustomOAuthProvider
            func delete(identifier: String) async throws(Supabase.Auth.Failure)
        }
    }
}

extension SupabaseAuthContracts.API.Admin.CustomProviders: HTTP.Interface {}

extension SupabaseAuthContracts.API.Admin.CustomProviders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auth/v1/admin/custom-providers"
        HTTP.Query.form(SupabaseAuthContracts.API.Admin.CustomProviders.Request.ListQuery.self)
    }
}

extension SupabaseAuthContracts.API.Admin.CustomProviders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/v1/admin/custom-providers"
        HTTP.Body.json(SupabaseAuthContracts.API.Admin.CustomProviders.Request.Create.self)
    }
}

extension SupabaseAuthContracts.API.Admin.CustomProviders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auth/v1/admin/custom-providers"
        \.identifier
    }
}

extension SupabaseAuthContracts.API.Admin.CustomProviders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "auth/v1/admin/custom-providers"
        \.identifier
        HTTP.Body.json(SupabaseAuthContracts.API.Admin.CustomProviders.Request.Update.self)
    }
}

extension SupabaseAuthContracts.API.Admin.CustomProviders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "auth/v1/admin/custom-providers"
        \.identifier
    }
}

extension SupabaseAuthContracts.API.Admin.CustomProviders {
    public enum Request {}
}

extension SupabaseAuthContracts.API.Admin.CustomProviders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var type: SupabaseAuthContracts.API.Admin.CustomProviders.Request.ListQuery.TypeValue?

        public init(type: SupabaseAuthContracts.API.Admin.CustomProviders.Request.ListQuery.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension SupabaseAuthContracts.API.Admin.CustomProviders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var providerType: SupabaseAuthContracts.API.Admin.CustomProviders.Request.Create.ProviderType
        public var identifier: String
        public var name: String
        public var clientId: String
        public var clientSecret: String?
        public var clientAuthMethod: SupabaseAuthContracts.API.Admin.CustomProviders.Request.Create.ClientAuthMethod?
        public var clientAssertionAudience: String?
        public var acceptableClientIds: [String]?
        public var scopes: [String]?
        public var pkceEnabled: Bool?
        public var attributeMapping: JSON?
        public var customClaimsAllowlist: [String]?
        public var authorizationParams: [String: String]?
        public var enabled: Bool?
        public var emailOptional: Bool?
        public var issuer: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var discoveryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var skipNonceCheck: Bool?
        public var authorizationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var tokenUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var userinfoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var jwksUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            providerType: SupabaseAuthContracts.API.Admin.CustomProviders.Request.Create.ProviderType,
            identifier: String,
            name: String,
            clientId: String,
            clientSecret: String? = nil,
            clientAuthMethod: SupabaseAuthContracts.API.Admin.CustomProviders.Request.Create.ClientAuthMethod? = nil,
            clientAssertionAudience: String? = nil,
            acceptableClientIds: [String]? = nil,
            scopes: [String]? = nil,
            pkceEnabled: Bool? = nil,
            attributeMapping: JSON? = nil,
            customClaimsAllowlist: [String]? = nil,
            authorizationParams: [String: String]? = nil,
            enabled: Bool? = nil,
            emailOptional: Bool? = nil,
            issuer: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            discoveryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            skipNonceCheck: Bool? = nil,
            authorizationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            tokenUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            userinfoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            jwksUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.providerType = providerType
            self.identifier = identifier
            self.name = name
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.clientAuthMethod = clientAuthMethod
            self.clientAssertionAudience = clientAssertionAudience
            self.acceptableClientIds = acceptableClientIds
            self.scopes = scopes
            self.pkceEnabled = pkceEnabled
            self.attributeMapping = attributeMapping
            self.customClaimsAllowlist = customClaimsAllowlist
            self.authorizationParams = authorizationParams
            self.enabled = enabled
            self.emailOptional = emailOptional
            self.issuer = issuer
            self.discoveryUrl = discoveryUrl
            self.skipNonceCheck = skipNonceCheck
            self.authorizationUrl = authorizationUrl
            self.tokenUrl = tokenUrl
            self.userinfoUrl = userinfoUrl
            self.jwksUri = jwksUri
        }
    }
}

extension SupabaseAuthContracts.API.Admin.CustomProviders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var clientId: String?
        public var clientSecret: String?
        public var clientAuthMethod: SupabaseAuthContracts.API.Admin.CustomProviders.Request.Update.ClientAuthMethod?
        public var clientAssertionAudience: String?
        public var acceptableClientIds: [String]?
        public var scopes: [String]?
        public var pkceEnabled: Bool?
        public var attributeMapping: JSON?
        public var customClaimsAllowlist: [String]?
        public var authorizationParams: [String: String]?
        public var enabled: Bool?
        public var emailOptional: Bool?
        public var issuer: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var discoveryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var skipNonceCheck: Bool?
        public var authorizationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var tokenUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var userinfoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var jwksUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            name: String? = nil,
            clientId: String? = nil,
            clientSecret: String? = nil,
            clientAuthMethod: SupabaseAuthContracts.API.Admin.CustomProviders.Request.Update.ClientAuthMethod? = nil,
            clientAssertionAudience: String? = nil,
            acceptableClientIds: [String]? = nil,
            scopes: [String]? = nil,
            pkceEnabled: Bool? = nil,
            attributeMapping: JSON? = nil,
            customClaimsAllowlist: [String]? = nil,
            authorizationParams: [String: String]? = nil,
            enabled: Bool? = nil,
            emailOptional: Bool? = nil,
            issuer: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            discoveryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            skipNonceCheck: Bool? = nil,
            authorizationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            tokenUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            userinfoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            jwksUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.name = name
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.clientAuthMethod = clientAuthMethod
            self.clientAssertionAudience = clientAssertionAudience
            self.acceptableClientIds = acceptableClientIds
            self.scopes = scopes
            self.pkceEnabled = pkceEnabled
            self.attributeMapping = attributeMapping
            self.customClaimsAllowlist = customClaimsAllowlist
            self.authorizationParams = authorizationParams
            self.enabled = enabled
            self.emailOptional = emailOptional
            self.issuer = issuer
            self.discoveryUrl = discoveryUrl
            self.skipNonceCheck = skipNonceCheck
            self.authorizationUrl = authorizationUrl
            self.tokenUrl = tokenUrl
            self.userinfoUrl = userinfoUrl
            self.jwksUri = jwksUri
        }
    }
}

extension SupabaseAuthContracts.API.Admin.CustomProviders {
    public enum Reply {}
}

extension SupabaseAuthContracts.API.Admin.CustomProviders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var providers: [Supabase.Auth.CustomOAuthProvider]?

        public init(providers: [Supabase.Auth.CustomOAuthProvider]? = nil) {
            self.providers = providers
        }
    }
}

extension SupabaseAuthContracts.API.Admin.CustomProviders.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension SupabaseAuthContracts.API.Admin.CustomProviders.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oauth2
        case oidc
    }
}

extension SupabaseAuthContracts.API.Admin.CustomProviders.Request.Create.ProviderType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oauth2": .oauth2
            case "oidc": .oidc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oauth2: "oauth2"
        case .oidc: "oidc"
        case .other(let value): value
        }
    }
}

extension SupabaseAuthContracts.API.Admin.CustomProviders.Request.Create.ClientAuthMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "client_secret": .clientSecret
            case "private_key_jwt": .privateKeyJwt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clientSecret: "client_secret"
        case .privateKeyJwt: "private_key_jwt"
        case .other(let value): value
        }
    }
}

extension SupabaseAuthContracts.API.Admin.CustomProviders.Request.Create {
    public enum ProviderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oauth2
        case oidc
        case other(String)
    }
}

extension SupabaseAuthContracts.API.Admin.CustomProviders.Request.Create {
    public enum ClientAuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientSecret
        case privateKeyJwt
        case other(String)
    }
}

extension SupabaseAuthContracts.API.Admin.CustomProviders.Request.Update.ClientAuthMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "client_secret": .clientSecret
            case "private_key_jwt": .privateKeyJwt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clientSecret: "client_secret"
        case .privateKeyJwt: "private_key_jwt"
        case .other(let value): value
        }
    }
}

extension SupabaseAuthContracts.API.Admin.CustomProviders.Request.Update {
    public enum ClientAuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientSecret
        case privateKeyJwt
        case other(String)
    }
}
