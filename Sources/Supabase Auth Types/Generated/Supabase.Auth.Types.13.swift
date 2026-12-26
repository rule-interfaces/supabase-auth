public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Supabase.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomOAuthProvider: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var providerType: Supabase.Auth.CustomOAuthProvider.ProviderType
        public var identifier: String
        public var name: String
        public var clientId: String
        public var clientAuthMethod: Supabase.Auth.CustomOAuthProvider.ClientAuthMethod?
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
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            providerType: Supabase.Auth.CustomOAuthProvider.ProviderType,
            identifier: String,
            name: String,
            clientId: String,
            clientAuthMethod: Supabase.Auth.CustomOAuthProvider.ClientAuthMethod? = nil,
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
            jwksUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.providerType = providerType
            self.identifier = identifier
            self.name = name
            self.clientId = clientId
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
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Supabase.Auth.CustomOAuthProvider.ProviderType {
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

extension Supabase.Auth.CustomOAuthProvider.ClientAuthMethod {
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

extension Supabase.Auth.CustomOAuthProvider {
    public enum ProviderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oauth2
        case oidc
        case other(String)
    }
}

extension Supabase.Auth.CustomOAuthProvider {
    public enum ClientAuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientSecret
        case privateKeyJwt
        case other(String)
    }
}
