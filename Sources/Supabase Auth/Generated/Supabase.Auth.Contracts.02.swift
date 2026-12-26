public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Supabase_Auth_Types

extension SupabaseAuthContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logout: Logout.Interface, Sendable {
        public protocol Interface {
            func create(_ query: SupabaseAuthContracts.API.Logout.Request.CreateQuery) async throws(Supabase.Auth.Failure)
        }
    }
}

extension SupabaseAuthContracts.API.Logout: HTTP.Interface {}

extension SupabaseAuthContracts.API.Logout.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/v1/logout"
        HTTP.Query.form(SupabaseAuthContracts.API.Logout.Request.CreateQuery.self)
    }
}

extension SupabaseAuthContracts.API.Logout {
    public enum Request {}
}

extension SupabaseAuthContracts.API.Logout.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var scope: SupabaseAuthContracts.API.Logout.Request.CreateQuery.Scope?

        public init(scope: SupabaseAuthContracts.API.Logout.Request.CreateQuery.Scope? = nil) {
            self.scope = scope
        }
    }
}

extension SupabaseAuthContracts.API.Logout.Request.CreateQuery.Scope {
    public var description: String { rawValue }
}

extension SupabaseAuthContracts.API.Logout.Request.CreateQuery {
    public enum Scope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case global
        case local
        case others
    }
}
