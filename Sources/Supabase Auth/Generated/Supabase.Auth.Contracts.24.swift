public import Coder
public import Domain
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_Domain
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Supabase_Auth_Types

extension SupabaseAuthContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sso: Sso.Interface, Sendable {
        public protocol Interface {
            var saml: SupabaseAuthContracts.API.Sso.Saml { get }
            func create(_ request: SupabaseAuthContracts.API.Sso.Request.Create) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Sso.Reply.Create
        }
    }
}

extension SupabaseAuthContracts.API.Sso: HTTP.Interface {}

extension SupabaseAuthContracts.API.Sso.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/v1/sso"
        HTTP.Body.json(SupabaseAuthContracts.API.Sso.Request.Create.self)
    }
}

extension SupabaseAuthContracts.API.Sso {
    public enum Request {}
}

extension SupabaseAuthContracts.API.Sso.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domain: Coder::Coder.Text<Domain::Domain>?
        public var providerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var skipHttpRedirect: Bool?
        public var codeChallenge: String?
        public var codeChallengeMethod: SupabaseAuthContracts.API.Sso.Request.Create.CodeChallengeMethod?
        public var gotrueMetaSecurity: Supabase.Auth.GoTrueSecurity?

        public init(
            domain: Coder::Coder.Text<Domain::Domain>? = nil,
            providerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            skipHttpRedirect: Bool? = nil,
            codeChallenge: String? = nil,
            codeChallengeMethod: SupabaseAuthContracts.API.Sso.Request.Create.CodeChallengeMethod? = nil,
            gotrueMetaSecurity: Supabase.Auth.GoTrueSecurity? = nil
        ) {
            self.domain = domain
            self.providerId = providerId
            self.redirectTo = redirectTo
            self.skipHttpRedirect = skipHttpRedirect
            self.codeChallenge = codeChallenge
            self.codeChallengeMethod = codeChallengeMethod
            self.gotrueMetaSecurity = gotrueMetaSecurity
        }
    }
}

extension SupabaseAuthContracts.API.Sso {
    public enum Reply {}
}

extension SupabaseAuthContracts.API.Sso.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.url = url
        }
    }
}

extension SupabaseAuthContracts.API.Sso.Request.Create.CodeChallengeMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plain": .plain
            case "s256": .s256
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .plain: "plain"
        case .s256: "s256"
        case .other(let value): value
        }
    }
}

extension SupabaseAuthContracts.API.Sso.Request.Create {
    public enum CodeChallengeMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plain
        case s256
        case other(String)
    }
}
