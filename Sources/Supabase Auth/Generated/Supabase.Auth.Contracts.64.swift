public import Supabase_Auth_Types

extension Supabase.Auth.Path.Factors.RecoveryCodes {
    public struct Verify: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path.Factors.RecoveryCodes {
    public var verify: Supabase.Auth.Path.Factors.RecoveryCodes.Verify { .init(contract: contract) }
}

extension Supabase.Auth.Path.Factors.RecoveryCodes.Verify {
    public func create(code: String) async throws(Supabase.Auth.Failure) -> Supabase.Auth.AccessTokenResponse {
        try await self.contract.factors.recoveryCodes.verify.create(SupabaseAuthContracts.API.Factors.RecoveryCodes.Verify.Request.Create(code: code))
    }
}
