#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Clerk_Types
    import Coder
    import Email
    import Form
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Shape of a list joined by commas`() {
            let fields = Clerk.Joined<Swift.String>.fields
            Self.record("Clerk.Joined.Fields.shape", expected: 2) {
                Benchmark.consume(fields.shape)
            }
        }

        @Test
        func `Verification of a phone number read from a stream`() {
            let coder = Clerk.PhoneNumber.Verification.coder
            let sample = [Byte](utf8: "{}")
            Self.record("Clerk.Alternatives.parse(_:)", expected: 0) {
                let bytes = sample
                let span = bytes.span
                var events = JSON.Span.Stream(span)
                do throws(JSON.Error) {
                    Benchmark.consume(try coder.parse(&events))
                } catch {}
            }
        }

        @Test
        func `Invitation from its values`() {
            let address = Coder.Text<Email.Address>("a@example.com", read: { try Email.Address($0) })
            Self.record("Clerk.Invitation.init(id:emailAddress:publicMetadata:status:createdAt:updatedAt:revoked:url:expiresAt:)", expected: 0) {
                Benchmark.consume(Clerk.Invitation(id: "inv_1", emailAddress: address, publicMetadata: .string("a"), status: .pending, createdAt: 1, updatedAt: 1))
            }
        }

        @Test
        func `Waitlist entry from its values`() {
            let address = Coder.Text<Email.Address>("a@example.com", read: { try Email.Address($0) })
            Self.record("Clerk.WaitlistEntry.init(id:emailAddress:status:createdAt:updatedAt:isLocked:invitation:)", expected: 0) {
                Benchmark.consume(Clerk.WaitlistEntry(id: "wle_1", emailAddress: address, status: .pending, createdAt: 1, updatedAt: 1))
            }
        }

        @Test
        func `Invitation of a waitlist entry from its values`() {
            let address = Coder.Text<Email.Address>("a@example.com", read: { try Email.Address($0) })
            Self.record("Clerk.WaitlistEntry.Invitation.init(id:emailAddress:publicMetadata:status:createdAt:updatedAt:revoked:url:expiresAt:)", expected: 0) {
                Benchmark.consume(Clerk.WaitlistEntry.Invitation(id: "inv_1", emailAddress: address, publicMetadata: .string("a"), status: .pending, createdAt: 1, updatedAt: 1))
            }
        }
    }
#endif
