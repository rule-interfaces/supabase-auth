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

extension SupabaseAuthContracts.API.Oauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SupabaseAuthContracts.API.Oauth.Token.Request.Create) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Oauth.Token.Reply.Create
        }
    }
}

extension SupabaseAuthContracts.API.Oauth.Token: HTTP.Interface {}

extension SupabaseAuthContracts.API.Oauth.Token.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/v1/oauth/token"
        HTTP.Body.form(SupabaseAuthContracts.API.Oauth.Token.Request.Create.self)
    }
}

extension SupabaseAuthContracts.API.Oauth.Token {
    public enum Request {}
}

extension SupabaseAuthContracts.API.Oauth.Token.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var grantType: SupabaseAuthContracts.API.Oauth.Token.Request.Create.GrantType
        public var code: String?
        public var redirectUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var codeVerifier: String?
        public var refreshToken: String?
        public var clientId: String?
        public var clientSecret: String?

        public init(
            grantType: SupabaseAuthContracts.API.Oauth.Token.Request.Create.GrantType,
            code: String? = nil,
            redirectUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            codeVerifier: String? = nil,
            refreshToken: String? = nil,
            clientId: String? = nil,
            clientSecret: String? = nil
        ) {
            self.grantType = grantType
            self.code = code
            self.redirectUri = redirectUri
            self.codeVerifier = codeVerifier
            self.refreshToken = refreshToken
            self.clientId = clientId
            self.clientSecret = clientSecret
        }
    }
}

extension SupabaseAuthContracts.API.Oauth.Token {
    public enum Reply {}
}

extension SupabaseAuthContracts.API.Oauth.Token.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accessToken: String?
        public var tokenType: String?
        public var expiresIn: Int64?
        public var refreshToken: String?
        public var scope: String?

        public init(accessToken: String? = nil, tokenType: String? = nil, expiresIn: Int64? = nil, refreshToken: String? = nil, scope: String? = nil) {
            self.accessToken = accessToken
            self.tokenType = tokenType
            self.expiresIn = expiresIn
            self.refreshToken = refreshToken
            self.scope = scope
        }
    }
}

extension SupabaseAuthContracts.API.Oauth.Token.Request.Create.GrantType {
    public var description: String { rawValue }
}

extension SupabaseAuthContracts.API.Oauth.Token.Request.Create {
    public enum GrantType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authorizationCode = "authorization_code"
        case refreshToken = "refresh_token"
    }
}
