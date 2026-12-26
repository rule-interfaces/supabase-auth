public import Supabase_Auth_Types

extension Supabase.Auth.Path.Factors.RecoveryCodes {
    public struct Regenerate: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path.Factors.RecoveryCodes {
    public var regenerate: Supabase.Auth.Path.Factors.RecoveryCodes.Regenerate { .init(contract: contract) }
}

extension Supabase.Auth.Path.Factors.RecoveryCodes.Regenerate {
    public func create() async throws(Supabase.Auth.Failure) -> Supabase.Auth.MFARecoveryCodes { try await self.contract.factors.recoveryCodes.regenerate.create() }
}
