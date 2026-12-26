public import Coder
public import IETF_RFC_9562
public import JSON
public import Supabase_Auth_Types

extension Supabase.Auth.Path.Admin.User {
    public struct Factor: Sendable {
        package let contract: SupabaseAuthContracts.API
        package let userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let factorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Supabase.Auth.Path.Admin.User {
    public func factor(_ factorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Supabase.Auth.Path.Admin.User.Factor { .init(contract: contract, userId: userId, factorId: factorId) }
}

extension Supabase.Auth.Path.Admin.User.Factor {
    public func update(_ request: JSON) async throws(Supabase.Auth.Failure) -> Supabase.Auth.MFAFactor {
        try await self.contract.admin.users.factors.update(userId: self.userId, factorId: self.factorId, request)
    }

    public func delete() async throws(Supabase.Auth.Failure) -> Supabase.Auth.MFAFactor { try await self.contract.admin.users.factors.delete(userId: self.userId, factorId: self.factorId) }
}
