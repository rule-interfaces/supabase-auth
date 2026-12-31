import Supabase_Auth
import Testing

@Suite struct `Supabase.Auth.Key Tests` {}

extension `Supabase.Auth.Key Tests` {
    @Test
    func `a key, a project and a token are read from their text and written as it`() {
        let text = Swift::String("abcdefghijklmnopqrst")

        #expect(Supabase.Auth.Key(text).description == text)
        #expect(Supabase.Auth.Project(text).description == text)
        #expect(Supabase.Auth.Token(text).description == text)
    }
}
