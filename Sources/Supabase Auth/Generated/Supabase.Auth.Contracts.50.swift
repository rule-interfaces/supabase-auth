public import Coder
public import Email
public import JSON
public import Supabase_Auth_Types

extension Supabase.Auth.Path {
    public struct Signup: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path {
    public var signup: Supabase.Auth.Path.Signup { .init(contract: contract) }
}

extension Supabase.Auth.Path.Signup {
    public func create(
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        phone: String? = nil,
        channel: SupabaseAuthContracts.API.Signup.Request.Create.Channel? = nil,
        password: String? = nil,
        data: JSON? = nil,
        codeChallenge: String? = nil,
        codeChallengeMethod: SupabaseAuthContracts.API.Signup.Request.Create.CodeChallengeMethod? = nil,
        gotrueMetaSecurity: Supabase.Auth.GoTrueSecurity? = nil
    ) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Signup.Reply.Create {
        try await self.contract.signup.create(
            SupabaseAuthContracts.API.Signup.Request.Create(
                email: email,
                phone: phone,
                channel: channel,
                password: password,
                data: data,
                codeChallenge: codeChallenge,
                codeChallengeMethod: codeChallengeMethod,
                gotrueMetaSecurity: gotrueMetaSecurity
            )
        )
    }
}
