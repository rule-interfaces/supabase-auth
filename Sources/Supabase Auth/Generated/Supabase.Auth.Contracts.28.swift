public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import Supabase_Auth_Types

extension SupabaseAuthContracts.API.Admin.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Factors: Factors.Interface, Sendable {
        public protocol Interface {
            func list(userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Supabase.Auth.Failure) -> [Supabase.Auth.MFAFactor]
            func update(
                userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                factorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: JSON
            ) async throws(Supabase.Auth.Failure) -> Supabase.Auth.MFAFactor
            func delete(userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, factorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Supabase.Auth.Failure) -> Supabase.Auth.MFAFactor
        }
    }
}

extension SupabaseAuthContracts.API.Admin.Users.Factors: HTTP.Interface {}

extension SupabaseAuthContracts.API.Admin.Users.Factors.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auth/v1/admin/users"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "factors"
    }
}

extension SupabaseAuthContracts.API.Admin.Users.Factors.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "auth/v1/admin/users"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "factors"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(JSON.self)
    }
}

extension SupabaseAuthContracts.API.Admin.Users.Factors.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "auth/v1/admin/users"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "factors"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}
