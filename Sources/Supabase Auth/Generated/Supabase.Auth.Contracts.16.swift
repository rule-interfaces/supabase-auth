public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Supabase_Auth_Types

extension SupabaseAuthContracts.API.Factors.RecoveryCodes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verify: Verify.Interface, Sendable {
        public protocol Interface {
            func create(_ request: SupabaseAuthContracts.API.Factors.RecoveryCodes.Verify.Request.Create) async throws(Supabase.Auth.Failure) -> Supabase.Auth.AccessTokenResponse
        }
    }
}

extension SupabaseAuthContracts.API.Factors.RecoveryCodes.Verify: HTTP.Interface {}

extension SupabaseAuthContracts.API.Factors.RecoveryCodes.Verify.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/v1/factors/recovery-codes/verify"
        HTTP.Body.json(SupabaseAuthContracts.API.Factors.RecoveryCodes.Verify.Request.Create.self)
    }
}

extension SupabaseAuthContracts.API.Factors.RecoveryCodes.Verify {
    public enum Request {}
}

extension SupabaseAuthContracts.API.Factors.RecoveryCodes.Verify.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: String

        public init(code: String) {
            self.code = code
        }
    }
}
