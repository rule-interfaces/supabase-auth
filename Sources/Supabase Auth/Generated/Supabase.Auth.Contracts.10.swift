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

extension SupabaseAuthContracts.API.User.Identities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authorize: Authorize.Interface, Sendable {
        public protocol Interface {
            func get(_ query: SupabaseAuthContracts.API.User.Identities.Authorize.Request.GetQuery) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.User.Identities.Authorize.Reply.Get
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
        public var skipHttpRedirect: Bool?
        public var codeChallenge: String?
        public var codeChallengeMethod: SupabaseAuthContracts.API.User.Identities.Authorize.Request.GetQuery.CodeChallengeMethod?

        public init(
            provider: String,
            scopes: String? = nil,
            redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            skipHttpRedirect: Bool? = nil,
            codeChallenge: String? = nil,
            codeChallengeMethod: SupabaseAuthContracts.API.User.Identities.Authorize.Request.GetQuery.CodeChallengeMethod? = nil
        ) {
            self.provider = provider
            self.scopes = scopes
            self.redirectTo = redirectTo
            self.skipHttpRedirect = skipHttpRedirect
            self.codeChallenge = codeChallenge
            self.codeChallengeMethod = codeChallengeMethod
        }
    }
}

extension SupabaseAuthContracts.API.User.Identities.Authorize {
    public enum Reply {}
}

extension SupabaseAuthContracts.API.User.Identities.Authorize.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.url = url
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
