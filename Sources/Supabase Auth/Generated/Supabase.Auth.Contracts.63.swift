public import Supabase_Auth_Types

extension Supabase.Auth.Path.Factors {
    public struct RecoveryCodes: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path.Factors {
    public var recoveryCodes: Supabase.Auth.Path.Factors.RecoveryCodes { .init(contract: contract) }
}

extension Supabase.Auth.Path.Factors.RecoveryCodes {
    public func get() async throws(Supabase.Auth.Failure) -> Supabase.Auth.MFARecoveryCodesStatus { try await self.contract.factors.recoveryCodes.get() }

    public func create(friendlyName: String? = nil) async throws(Supabase.Auth.Failure) -> Supabase.Auth.MFARecoveryCodes {
        try await self.contract.factors.recoveryCodes.create(SupabaseAuthContracts.API.Factors.RecoveryCodes.Request.Create(friendlyName: friendlyName))
    }

    public func delete() async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Factors.RecoveryCodes.Reply.Delete { try await self.contract.factors.recoveryCodes.delete() }
}
