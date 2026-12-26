public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface
public import Supabase_Auth_Types

extension SupabaseAuthContracts.API.Oauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authorize: Authorize.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: SupabaseAuthContracts.API.Oauth.Authorize.Request.GetQuery
            ) async throws(Supabase.Auth.Failure) -> HTTP.Reply.Message<SupabaseAuthContracts.API.Oauth.Authorize.Reply.GetHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension SupabaseAuthContracts.API.Oauth.Authorize: HTTP.Interface {}

extension SupabaseAuthContracts.API.Oauth.Authorize.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auth/v1/oauth/authorize"
        HTTP.Query.form(SupabaseAuthContracts.API.Oauth.Authorize.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, SupabaseAuthContracts.API.Oauth.Authorize.Reply.GetHeaders>, HTTP.Reply.Nothing>, Supabase.Auth.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(SupabaseAuthContracts.API.Oauth.Authorize.Reply.GetHeaders.self), HTTP.Reply.Nothing(), redirects: true), or: Supabase.Auth.Failure.refusal)
    }
}

extension SupabaseAuthContracts.API.Oauth.Authorize {
    public enum Request {}
}

extension SupabaseAuthContracts.API.Oauth.Authorize.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public let responseType: SupabaseAuthContracts.API.Oauth.Authorize.Request.GetQuery.ResponseType
        public var clientId: String
        public var redirectUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var codeChallenge: String
        public let codeChallengeMethod: SupabaseAuthContracts.API.Oauth.Authorize.Request.GetQuery.CodeChallengeMethod
        public var scope: String?
        public var state: String?

        public init(clientId: String, redirectUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>, codeChallenge: String, scope: String? = nil, state: String? = nil) {
            self.clientId = clientId
            self.redirectUri = redirectUri
            self.codeChallenge = codeChallenge
            self.scope = scope
            self.state = state
            self.responseType = .code
            self.codeChallengeMethod = .s256
        }

        private init(
            responseType: SupabaseAuthContracts.API.Oauth.Authorize.Request.GetQuery.ResponseType,
            clientId: String,
            redirectUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            codeChallenge: String,
            codeChallengeMethod: SupabaseAuthContracts.API.Oauth.Authorize.Request.GetQuery.CodeChallengeMethod,
            scope: String?,
            state: String?
        ) {
            self.responseType = responseType
            self.clientId = clientId
            self.redirectUri = redirectUri
            self.codeChallenge = codeChallenge
            self.codeChallengeMethod = codeChallengeMethod
            self.scope = scope
            self.state = state
        }
    }
}

extension SupabaseAuthContracts.API.Oauth.Authorize {
    public enum Reply {}
}

extension SupabaseAuthContracts.API.Oauth.Authorize.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.location = location
        }
    }
}

extension SupabaseAuthContracts.API.Oauth.Authorize.Request.GetQuery.ResponseType {
    public var description: String { rawValue }
}

extension SupabaseAuthContracts.API.Oauth.Authorize.Request.GetQuery.CodeChallengeMethod {
    public var description: String { rawValue }
}

extension SupabaseAuthContracts.API.Oauth.Authorize.Request.GetQuery {
    public enum ResponseType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case code
    }
}

extension SupabaseAuthContracts.API.Oauth.Authorize.Request.GetQuery {
    public enum CodeChallengeMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case s256 = "S256"
    }
}

extension SupabaseAuthContracts.API.Oauth.Authorize.Reply.GetHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SupabaseAuthContracts.API.Oauth.Authorize.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.location = location
        }
    }
}
