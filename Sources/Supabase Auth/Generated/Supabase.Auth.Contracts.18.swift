public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Supabase_Auth_Types

extension SupabaseAuthContracts.API.Factors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RecoveryCodes: RecoveryCodes.Interface, Sendable {
        public protocol Interface {
            var verify: SupabaseAuthContracts.API.Factors.RecoveryCodes.Verify { get }
            var regenerate: SupabaseAuthContracts.API.Factors.RecoveryCodes.Regenerate { get }
            func get() async throws(Supabase.Auth.Failure) -> Supabase.Auth.MFARecoveryCodesStatus
            func create(_ request: SupabaseAuthContracts.API.Factors.RecoveryCodes.Request.Create) async throws(Supabase.Auth.Failure) -> Supabase.Auth.MFARecoveryCodes
            func delete() async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Factors.RecoveryCodes.Reply.Delete
        }
    }
}

extension SupabaseAuthContracts.API.Factors.RecoveryCodes: HTTP.Interface {}

extension SupabaseAuthContracts.API.Factors.RecoveryCodes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auth/v1/factors/recovery-codes"
    }
}

extension SupabaseAuthContracts.API.Factors.RecoveryCodes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/v1/factors/recovery-codes"
        HTTP.Body.json(SupabaseAuthContracts.API.Factors.RecoveryCodes.Request.Create.self)
    }
}

extension SupabaseAuthContracts.API.Factors.RecoveryCodes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "auth/v1/factors/recovery-codes"
    }
}

extension SupabaseAuthContracts.API.Factors.RecoveryCodes {
    public enum Request {}
}

extension SupabaseAuthContracts.API.Factors.RecoveryCodes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var friendlyName: String?

        public init(friendlyName: String? = nil) {
            self.friendlyName = friendlyName
        }
    }
}

extension SupabaseAuthContracts.API.Factors.RecoveryCodes {
    public enum Reply {}
}

extension SupabaseAuthContracts.API.Factors.RecoveryCodes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.id = id
        }
    }
}
