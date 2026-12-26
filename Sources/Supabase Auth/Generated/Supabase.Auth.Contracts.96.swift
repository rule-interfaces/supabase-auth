public import Coder
public import IETF_RFC_9562
public import Supabase_Auth_Types

extension Supabase.Auth.Path {
    public struct Factor: Sendable {
        package let contract: SupabaseAuthContracts.API
        package let factorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Supabase.Auth.Path {
    public func factor(_ factorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Supabase.Auth.Path.Factor { .init(contract: contract, factorId: factorId) }
}

extension Supabase.Auth.Path.Factor {
    public func challenge(channel: SupabaseAuthContracts.API.Factors.Request.Challenge.Channel? = nil) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Factors.Reply.Challenge {
        try await self.contract.factors.challenge(factorId: self.factorId, SupabaseAuthContracts.API.Factors.Request.Challenge(channel: channel))
    }

    public func verify(
        challengeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        code: String? = nil,
        webauthn: SupabaseAuthContracts.API.Factors.Request.Verify.Webauthn? = nil
    ) async throws(Supabase.Auth.Failure) -> Supabase.Auth.AccessTokenResponse {
        try await self.contract.factors.verify(factorId: self.factorId, SupabaseAuthContracts.API.Factors.Request.Verify(challengeId: challengeId, code: code, webauthn: webauthn))
    }

    public func delete() async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Factors.Reply.Delete { try await self.contract.factors.delete(factorId: self.factorId) }
}
