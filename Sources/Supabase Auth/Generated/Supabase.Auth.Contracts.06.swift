public import Coder
public import Email
import Email_Form
import Email_JSON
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

extension SupabaseAuthContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recover: Recover.Interface, Sendable {
        public protocol Interface {
            func create(_ query: SupabaseAuthContracts.API.Recover.Request.CreateQuery, _ request: SupabaseAuthContracts.API.Recover.Request.Create) async throws(Supabase.Auth.Failure) -> JSON
        }
    }
}

extension SupabaseAuthContracts.API.Recover: HTTP.Interface {}

extension SupabaseAuthContracts.API.Recover.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/v1/recover"
        HTTP.Query.form(SupabaseAuthContracts.API.Recover.Request.CreateQuery.self)
        HTTP.Body.json(SupabaseAuthContracts.API.Recover.Request.Create.self)
    }
}

extension SupabaseAuthContracts.API.Recover {
    public enum Request {}
}

extension SupabaseAuthContracts.API.Recover.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.redirectTo = redirectTo
        }
    }
}

extension SupabaseAuthContracts.API.Recover.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var codeChallenge: String?
        public var codeChallengeMethod: SupabaseAuthContracts.API.Recover.Request.Create.CodeChallengeMethod?
        public var gotrueMetaSecurity: Supabase.Auth.GoTrueSecurity?

        public init(
            email: Coder::Coder.Text<Email::Email.Address>,
            codeChallenge: String? = nil,
            codeChallengeMethod: SupabaseAuthContracts.API.Recover.Request.Create.CodeChallengeMethod? = nil,
            gotrueMetaSecurity: Supabase.Auth.GoTrueSecurity? = nil
        ) {
            self.email = email
            self.codeChallenge = codeChallenge
            self.codeChallengeMethod = codeChallengeMethod
            self.gotrueMetaSecurity = gotrueMetaSecurity
        }
    }
}

extension SupabaseAuthContracts.API.Recover.Request.Create.CodeChallengeMethod {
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

extension SupabaseAuthContracts.API.Recover.Request.Create {
    public enum CodeChallengeMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plain
        case s256
        case other(String)
    }
}
