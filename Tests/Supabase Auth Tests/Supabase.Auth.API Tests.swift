import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Supabase_Auth
import Supabase_Auth_Test_Support
import Testing

@Suite struct `Supabase.Auth.API Tests` {}

extension `Supabase.Auth.API Tests` {
    static let id = "14c1560e-2749-4522-bb62-d1458451830a"

    static func text(_ content: [Byte]?) -> Swift.String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func members(_ json: JSON) -> [Swift.String: JSON] {
        Dictionary(uniqueKeysWithValues: (json.object ?? []).map { ($0.key, $0.value) })
    }

    static func answering(
        _ status: IETF.RFC.`9110`.Status,
        _ body: Swift.String = "",
        headers: [IETF.RFC.`9110`.Field] = []
    ) -> Supabase.Auth.Path {
        Supabase.Auth.Path(
            Supabase.Auth.API(sending: { _ in
                var response = HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
                for field in headers { response.headers.append(field) }
                return response
            })
        )
    }

    static func field(_ name: Swift.String, _ value: Swift.String) -> IETF.RFC.`9110`.Field {
        IETF.RFC.`9110`.Field(name: .init(unchecked: name), value: .init(unchecked: value))
    }

    @Test(arguments: [
        #"{"email":"user@example.com","password":"password1"}"#,
        #"{"refresh_token":"4nYUCw0wZR_DNOTSDbSGMQ"}"#,
        #"{"auth_code":"009e5066-fc11-4eca-8c8c-6fd82aa263f2","code_verifier":"ktPNXpR65N6JtgzQA8_5HHtH6PBSAahMNoLKRzQEa0Tzgl.vdV"}"#,
    ])
    func `the examples of a token request are read and written back`(example: Swift.String) throws {
        let request = try Supabase.Auth.API.Token.Request.Create.coder.parse(json: Self.json(example))
        let call = Supabase.Auth.API.Call.token(.create(.init(.init(grantType: .password), request)))
        let sent = try Supabase.Auth.API.router.request(for: call)

        #expect(sent.method == .post)
        #expect(sent.target.reference == "/auth/v1/token?grant_type=password")
        #expect(try Self.members(Self.json(Self.text(sent.content))) == Self.members(Self.json(example)))
        #expect(try Supabase.Auth.API.Laws.reads(call))
    }

    @Test
    func `the example of a custom provider is read and written back`() throws {
        let example =
            #"{"provider_type":"oidc","identifier":"mycompany","name":"My Company SSO","client_id":"your-client-id","client_secret":"your-client-secret","issuer":"https://accounts.mycompany.com","scopes":["email","profile"]}"#
        let request = try Supabase.Auth.API.Admin.CustomProviders.Request.Create.coder.parse(json: Self.json(example))

        #expect(request.providerType == .oidc)
        #expect(request.issuer?.text == "https://accounts.mycompany.com")
        #expect(try Self.members(Supabase.Auth.API.Admin.CustomProviders.Request.Create.coder.json(request)) == Self.members(Self.json(example)))
    }

    @Test
    func `the example of a challenge is read as the kind it is`() async throws {
        let auth = Self.answering(.ok, #"{"id":"\#(Self.id)","type":"totp","expires_at":1674840917}"#)
        let reply = try await auth.factor(.init(text: Self.id)).challenge()

        guard case .totpPhoneChallengeResponse(let challenge) = reply else {
            Issue.record("read as another kind of challenge")
            return
        }
        #expect(challenge.id.text == Self.id)
        #expect(challenge.type == .totp)
        #expect(challenge.expiresAt == 1_674_840_917)
    }

    @Test
    func `a sign-up gives a session, or the user who must confirm first`() async throws {
        let session = Self.answering(.ok, #"{"access_token":"a","token_type":"bearer","expires_in":3600,"refresh_token":"r","user":{"id":"\#(Self.id)"}}"#)
        let user = Self.answering(.ok, #"{"id":"\#(Self.id)","aud":"authenticated","email":"user@example.com"}"#)

        guard case .accessTokenResponse(let opened) = try await session.signup.create(email: .init(text: "user@example.com"), password: "password1"),
            case .user(let waiting) = try await user.signup.create(email: .init(text: "user@example.com"), password: "password1")
        else {
            Issue.record("the two replies are not told apart")
            return
        }
        #expect(opened.refreshToken == "r")
        #expect(opened.user?.id.text == Self.id)
        #expect(waiting.email == "user@example.com")
    }

    @Test
    func `a sign-in with a provider gives the address to open`() async throws {
        let address = "https://accounts.google.com/o/oauth2/v2/auth?client_id=1"
        let auth = Self.answering(.found, headers: [Self.field("Location", address)])

        #expect(try await auth.authorize.getReply(provider: "google").headers.location?.text == address)
    }

    @Test
    func `the metadata of SAML is given as its bytes`() async throws {
        let auth = Self.answering(.ok, "<EntityDescriptor/>", headers: [Self.field("Content-Type", "application/xml")])

        #expect(try await Self.text(auth.sso.saml.metadata.get()) == "<EntityDescriptor/>")
    }

    @Test(arguments: [
        (Supabase.Auth.API.Call.factors(.recoveryCodes(.get(.init()))), "/auth/v1/factors/recovery-codes"),
        (Supabase.Auth.API.Call.factors(.recoveryCodes(.delete(.init()))), "/auth/v1/factors/recovery-codes"),
        (Supabase.Auth.API.Call.factors(.recoveryCodes(.verify(.create(.init(.init(code: "k4m9x7qp2ab8ht3z")))))), "/auth/v1/factors/recovery-codes/verify"),
        (Supabase.Auth.API.Call.factors(.delete(.init(factorId: .init(text: id)))), "/auth/v1/factors/\(id)"),
        (Supabase.Auth.API.Call.factors(.verify(.init(factorId: .init(text: id), .init(challengeId: .init(text: id), code: "123456")))), "/auth/v1/factors/\(id)/verify"),
        (Supabase.Auth.API.Call.reauthenticate(.get(.init())), "/auth/v1/reauthenticate"),
        (Supabase.Auth.API.Call.sso(.saml(.metadata(.get(.init(.init(download: true)))))), "/auth/v1/sso/saml/metadata?download=true"),
    ])
    func `calls with similar addresses are each read back`(call: Supabase.Auth.API.Call, reference: Swift.String) throws {
        #expect(try Supabase.Auth.API.router.request(for: call).target.reference == reference)
        #expect(try Supabase.Auth.API.Laws.reads(call))
    }

    @Test
    func `the example of a recovery code is sent to its own address`() throws {
        let call = Supabase.Auth.API.Call.factors(.recoveryCodes(.verify(.create(.init(.init(code: "k4m9x7qp2ab8ht3z"))))))
        let request = try Supabase.Auth.API.router.request(for: call)

        #expect(request.target.reference == "/auth/v1/factors/recovery-codes/verify")
        #expect(Self.text(request.content) == #"{"code":"k4m9x7qp2ab8ht3z"}"#)
    }

    @Test(
        arguments: [
            (#"{"code":422,"error_code":"weak_password","msg":"Password is too short"}"#, "weak_password", "Password is too short"),
            (#"{"error":"invalid_request","error_description":"Password is too short"}"#, "invalid_request", "Password is too short"),
            ("Bad Gateway", nil, nil),
        ] as [(Swift.String, Swift.String?, Swift.String?)]
    )
    func `a refusal gives Supabase's code and words`(body: Swift.String, code: Swift.String?, reason: Swift.String?) async {
        let auth = Self.answering(.unprocessableContent, body)

        await #expect(throws: Supabase.Auth.Failure.refused(.unprocessableContent, code: code, reason: reason)) {
            _ = try await auth.health.get()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Supabase.Auth.Failure.refused(.badRequest, code: "validation_failed", reason: "no email")
        var response = HTTP.Router.Response(status: .ok)
        try Supabase.Auth.Failure.refusal.serialize(failure, into: &response)

        #expect(try Supabase.Auth.Failure.refusal.parse(&response) == failure)
    }
}
