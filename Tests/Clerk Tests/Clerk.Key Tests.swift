import Clerk
import Testing

@Suite struct `Clerk.Key Tests` {}

extension `Clerk.Key Tests` {
    @Test(arguments: ["sk_test_example", ""])
    func `a key made from a string is written as that string`(text: Swift.String) {
        let key = Clerk.Key(text)

        #expect(key.description == text)
        #expect(key == Clerk.Key(rawValue: text))
    }
}
