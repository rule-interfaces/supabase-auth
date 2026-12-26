public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Supabase_Auth_Types

extension SupabaseAuthContracts.API.Factors.RecoveryCodes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Regenerate: Regenerate.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Supabase.Auth.Failure) -> Supabase.Auth.MFARecoveryCodes
        }
    }
}

extension SupabaseAuthContracts.API.Factors.RecoveryCodes.Regenerate: HTTP.Interface {}

extension SupabaseAuthContracts.API.Factors.RecoveryCodes.Regenerate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/v1/factors/recovery-codes/regenerate"
    }
}
