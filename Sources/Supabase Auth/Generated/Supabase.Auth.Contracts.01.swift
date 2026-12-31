public import Coder
public import Email
import Email_Form
import Email_JSON
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Supabase_Auth_Types

extension SupabaseAuthContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: SupabaseAuthContracts.API.Token.Request.CreateQuery,
                _ request: SupabaseAuthContracts.API.Token.Request.Create
            ) async throws(Supabase.Auth.Failure) -> Supabase.Auth.AccessTokenResponse
        }
    }
}

extension SupabaseAuthContracts.API.Token: HTTP.Interface {}

extension SupabaseAuthContracts.API.Token.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/v1/token"
        HTTP.Query.form(SupabaseAuthContracts.API.Token.Request.CreateQuery.self)
        HTTP.Body.json(SupabaseAuthContracts.API.Token.Request.Create.self)
    }
}

extension SupabaseAuthContracts.API.Token {
    public enum Request {}
}

extension SupabaseAuthContracts.API.Token.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var grantType: SupabaseAuthContracts.API.Token.Request.CreateQuery.GrantType

        public init(grantType: SupabaseAuthContracts.API.Token.Request.CreateQuery.GrantType) {
            self.grantType = grantType
        }
    }
}

extension SupabaseAuthContracts.API.Token.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var refreshToken: String?
        public var password: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var phone: String?
        public var idToken: String?
        public var accessToken: String?
        public var nonce: String?
        public var provider: SupabaseAuthContracts.API.Token.Request.Create.Provider?
        public var clientId: String?
        public var issuer: String?
        public var linkIdentity: Bool?
        public var gotrueMetaSecurity: Supabase.Auth.GoTrueSecurity?
        public var authCode: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var codeVerifier: String?
        public var message: String?
        public var signature: String?
        public var chain: SupabaseAuthContracts.API.Token.Request.Create.Chain?

        public init(
            refreshToken: String? = nil,
            password: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            phone: String? = nil,
            idToken: String? = nil,
            accessToken: String? = nil,
            nonce: String? = nil,
            provider: SupabaseAuthContracts.API.Token.Request.Create.Provider? = nil,
            clientId: String? = nil,
            issuer: String? = nil,
            linkIdentity: Bool? = nil,
            gotrueMetaSecurity: Supabase.Auth.GoTrueSecurity? = nil,
            authCode: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            codeVerifier: String? = nil,
            message: String? = nil,
            signature: String? = nil,
            chain: SupabaseAuthContracts.API.Token.Request.Create.Chain? = nil
        ) {
            self.refreshToken = refreshToken
            self.password = password
            self.email = email
            self.phone = phone
            self.idToken = idToken
            self.accessToken = accessToken
            self.nonce = nonce
            self.provider = provider
            self.clientId = clientId
            self.issuer = issuer
            self.linkIdentity = linkIdentity
            self.gotrueMetaSecurity = gotrueMetaSecurity
            self.authCode = authCode
            self.codeVerifier = codeVerifier
            self.message = message
            self.signature = signature
            self.chain = chain
        }
    }
}

extension SupabaseAuthContracts.API.Token.Request.CreateQuery.GrantType {
    public var description: String { rawValue }
}

extension SupabaseAuthContracts.API.Token.Request.CreateQuery {
    public enum GrantType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case password
        case refreshToken = "refresh_token"
        case idToken = "id_token"
        case pkce
        case web3
    }
}

extension SupabaseAuthContracts.API.Token.Request.Create.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "google": .google
            case "apple": .apple
            case "azure": .azure
            case "facebook": .facebook
            case "keycloak": .keycloak
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .google: "google"
        case .apple: "apple"
        case .azure: "azure"
        case .facebook: "facebook"
        case .keycloak: "keycloak"
        case .other(let value): value
        }
    }
}

extension SupabaseAuthContracts.API.Token.Request.Create.Chain {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "solana": .solana
            case "ethereum": .ethereum
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .solana: "solana"
        case .ethereum: "ethereum"
        case .other(let value): value
        }
    }
}

extension SupabaseAuthContracts.API.Token.Request.Create {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case google
        case apple
        case azure
        case facebook
        case keycloak
        case other(String)
    }
}

extension SupabaseAuthContracts.API.Token.Request.Create {
    public enum Chain: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case solana
        case ethereum
        case other(String)
    }
}
