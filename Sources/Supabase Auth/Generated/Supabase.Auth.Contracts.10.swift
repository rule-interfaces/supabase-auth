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

extension SupabaseAuthContracts.API.User.Identities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authorize: Authorize.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: SupabaseAuthContracts.API.User.Identities.Authorize.Request.GetQuery
            ) async throws(Supabase.Auth.Failure) -> HTTP.Reply.Message<SupabaseAuthContracts.API.User.Identities.Authorize.Reply.GetHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension SupabaseAuthContracts.API.User.Identities.Authorize: HTTP.Interface {}

extension SupabaseAuthContracts.API.User.Identities.Authorize.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auth/v1/user/identities/authorize"
        HTTP.Query.form(SupabaseAuthContracts.API.User.Identities.Authorize.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, SupabaseAuthContracts.API.User.Identities.Authorize.Reply.GetHeaders>, HTTP.Reply.Nothing>,
            Supabase.Auth.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(SupabaseAuthContracts.API.User.Identities.Authorize.Reply.GetHeaders.self), HTTP.Reply.Nothing(), redirects: true), or: Supabase.Auth.Failure.refusal)
    }
}

extension SupabaseAuthContracts.API.User.Identities.Authorize {
    public enum Request {}
}

extension SupabaseAuthContracts.API.User.Identities.Authorize.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var provider: String
        public var scopes: String?
        public var redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var codeChallenge: String?
        public var codeChallengeMethod: SupabaseAuthContracts.API.User.Identities.Authorize.Request.GetQuery.CodeChallengeMethod?

        public init(
            provider: String,
            scopes: String? = nil,
            redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            codeChallenge: String? = nil,
            codeChallengeMethod: SupabaseAuthContracts.API.User.Identities.Authorize.Request.GetQuery.CodeChallengeMethod? = nil
        ) {
            self.provider = provider
            self.scopes = scopes
            self.redirectTo = redirectTo
            self.codeChallenge = codeChallenge
            self.codeChallengeMethod = codeChallengeMethod
        }
    }
}

extension SupabaseAuthContracts.API.User.Identities.Authorize {
    public enum Reply {}
}

extension SupabaseAuthContracts.API.User.Identities.Authorize.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.location = location
        }
    }
}

extension SupabaseAuthContracts.API.User.Identities.Authorize.Request.GetQuery.CodeChallengeMethod {
    public var description: String { rawValue }
}

extension SupabaseAuthContracts.API.User.Identities.Authorize.Request.GetQuery {
    public enum CodeChallengeMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plain
        case s256
    }
}

extension SupabaseAuthContracts.API.User.Identities.Authorize.Reply.GetHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SupabaseAuthContracts.API.User.Identities.Authorize.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.location = location
        }
    }
}
