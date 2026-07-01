//  DecodingTests.swift

import Testing
import Foundation
@testable import ToggleGen

@Suite("Decoding")
struct DecodingTests {

    @Suite("Toggle")
    struct ToggleTests {

        @Test("Decodes a toggle with an empty string value")
        func emptyStringValue() throws {
            let json = #"{"variable": "my_toggle", "string": ""}"#.data(using: .utf8)!
            let toggle = try JSONDecoder().decode(Toggle.self, from: json)
            #expect(toggle.variable == "my_toggle")
            #expect(toggle.value == .string(""))
        }

        @Test("Decodes a toggle with a non-empty string value")
        func nonEmptyStringValue() throws {
            let json = #"{"variable": "my_toggle", "string": "hello"}"#.data(using: .utf8)!
            let toggle = try JSONDecoder().decode(Toggle.self, from: json)
            #expect(toggle.value == .string("hello"))
        }
    }

    @Suite("Object")
    struct ObjectTests {

        @Test("Decodes a non-empty object")
        func nonEmptyObject() throws {
            let json = #"{"key": "value"}"#.data(using: .utf8)!
            let object = try JSONDecoder().decode(Object.self, from: json)
            #expect(object.map == ["key": .string("value")])
        }

        @Test("Decodes an empty object without throwing")
        func emptyObject() throws {
            let json = "{}".data(using: .utf8)!
            let object = try JSONDecoder().decode(Object.self, from: json)
            #expect(object.map.isEmpty)
        }

        @Test("Throws on empty string key")
        func emptyKey() {
            let json = #"{"": "value"}"#.data(using: .utf8)!
            #expect(throws: (any Error).self) {
                try JSONDecoder().decode(Object.self, from: json)
            }
        }
    }
}
