public import Coder
public import IETF_RFC_9562
public import Supabase_Auth_Types

extension Supabase.Auth.Path.Admin.User {
    public struct Factors: Sendable {
        package let contract: SupabaseAuthContracts.API
        package let userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Supabase.Auth.Path.Admin.User {
    public var factors: Supabase.Auth.Path.Admin.User.Factors { .init(contract: contract, userId: userId) }
}

extension Supabase.Auth.Path.Admin.User.Factors {
    public func list() async throws(Supabase.Auth.Failure) -> [Supabase.Auth.MFAFactor] { try await self.contract.admin.users.factors.list(userId: self.userId) }
}
