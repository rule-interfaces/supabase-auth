public import Coder
public import Email
public import IETF_RFC_3986
public import JSON
public import Supabase_Auth_Types

extension Supabase.Auth.Path {
    public struct Recover: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path {
    public var recover: Supabase.Auth.Path.Recover { .init(contract: contract) }
}

extension Supabase.Auth.Path.Recover {
    public func create(
        email: Coder::Coder.Text<Email::Email.Address>,
        redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        codeChallenge: String? = nil,
        codeChallengeMethod: SupabaseAuthContracts.API.Recover.Request.Create.CodeChallengeMethod? = nil,
        gotrueMetaSecurity: Supabase.Auth.GoTrueSecurity? = nil
    ) async throws(Supabase.Auth.Failure) -> JSON {
        try await self.contract.recover.create(
            SupabaseAuthContracts.API.Recover.Request.CreateQuery(redirectTo: redirectTo),
            SupabaseAuthContracts.API.Recover.Request.Create(email: email, codeChallenge: codeChallenge, codeChallengeMethod: codeChallengeMethod, gotrueMetaSecurity: gotrueMetaSecurity)
        )
    }
}
