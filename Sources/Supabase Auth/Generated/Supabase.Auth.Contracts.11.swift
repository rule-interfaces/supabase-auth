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

extension SupabaseAuthContracts.API.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Identities: Identities.Interface, Sendable {
        public protocol Interface {
            var authorize: SupabaseAuthContracts.API.User.Identities.Authorize { get }
            func delete(identityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Supabase.Auth.Failure) -> JSON
        }
    }
}

extension SupabaseAuthContracts.API.User.Identities: HTTP.Interface {}

extension SupabaseAuthContracts.API.User.Identities.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "auth/v1/user/identities"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}
