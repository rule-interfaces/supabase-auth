public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Supabase.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TOTPPhoneChallengeResponse: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var type: Supabase.Auth.TOTPPhoneChallengeResponse.TypeValue
        public var expiresAt: Int64

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Supabase.Auth.TOTPPhoneChallengeResponse.TypeValue, expiresAt: Int64) {
            self.id = id
            self.type = type
            self.expiresAt = expiresAt
        }
    }
}

extension Supabase.Auth.TOTPPhoneChallengeResponse.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "totp": .totp
            case "phone": .phone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .totp: "totp"
        case .phone: "phone"
        case .other(let value): value
        }
    }
}

extension Supabase.Auth.TOTPPhoneChallengeResponse {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case totp
        case phone
        case other(String)
    }
}
