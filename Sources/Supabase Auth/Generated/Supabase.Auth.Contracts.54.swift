public import Coder
public import Email
public import JSON
public import Supabase_Auth_Types

extension Supabase.Auth.Path {
    public struct Otp: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path {
    public var otp: Supabase.Auth.Path.Otp { .init(contract: contract) }
}

extension Supabase.Auth.Path.Otp {
    public func create(
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        phone: String? = nil,
        channel: SupabaseAuthContracts.API.Otp.Request.Create.Channel? = nil,
        createUser: Bool? = nil,
        data: JSON? = nil,
        codeChallengeMethod: SupabaseAuthContracts.API.Otp.Request.Create.CodeChallengeMethod? = nil,
        codeChallenge: String? = nil,
        gotrueMetaSecurity: Supabase.Auth.GoTrueSecurity? = nil
    ) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Otp.Reply.Create {
        try await self.contract.otp.create(
            SupabaseAuthContracts.API.Otp.Request.Create(
                email: email,
                phone: phone,
                channel: channel,
                createUser: createUser,
                data: data,
                codeChallengeMethod: codeChallengeMethod,
                codeChallenge: codeChallenge,
                gotrueMetaSecurity: gotrueMetaSecurity
            )
        )
    }
}
