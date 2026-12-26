public import Coder
public import IETF_RFC_3986
public import Supabase_Auth_Types

extension Supabase.Auth.Path {
    public struct Factors: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path {
    public var factors: Supabase.Auth.Path.Factors { .init(contract: contract) }
}

extension Supabase.Auth.Path.Factors {
    public func create(
        factorType: SupabaseAuthContracts.API.Factors.Request.Create.FactorType,
        friendlyName: String? = nil,
        issuer: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        phone: String? = nil
    ) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Factors.Reply.Create {
        try await self.contract.factors.create(SupabaseAuthContracts.API.Factors.Request.Create(factorType: factorType, friendlyName: friendlyName, issuer: issuer, phone: phone))
    }
}
