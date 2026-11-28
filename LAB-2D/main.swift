import Foundation


enum ValidationError: Error {
    case emptyName
    case invalidMark(Int)
    case invalidID(String)
}

extension ValidationError: CustomStringConvertible {
    var description: String {
        switch self {
        case .emptyName:
            return "Student name cannot be empty."
        case .invalidMark(let mark):
            return "Mark \(mark) is out of valid range (0–100)."
        case .invalidID(let id):
            return "ID '\(id)' is invalid. Must start with 'S' followed by digits."
        }
    }
}


struct Student {
    let id: String
    let name: String
    let mark: Int
}


func registerStudent(id: String, name: String, mark: Int) throws -> Student {
    guard !name.trimmingCharacters(in: .whitespaces).isEmpty else {
        throw ValidationError.emptyName
    }

    guard id.count >= 2,
          id.first == "S",
          id.dropFirst().allSatisfy({ $0.isNumber }) else {
        throw ValidationError.invalidID(id)
    }

    guard mark >= 0 && mark <= 100 else {
        throw ValidationError.invalidMark(mark)
    }

    return Student(id: id, name: name, mark: mark)
}


func handleRegistration(id: String, name: String, mark: Int) {
    do {
        let student = try registerStudent(id: id, name: name, mark: mark)
        print("Registered: \(student.name) [\(student.id)] with mark \(student.mark)")
    } catch ValidationError.emptyName {
        print("Error: Student name cannot be empty.")
    } catch ValidationError.invalidMark(let m) {
        print("Error: Mark \(m) is out of range. Must be 0–100.")
    } catch ValidationError.invalidID(let id) {
        print("Error: '\(id)' is not a valid student ID.")
    } catch {
        print("Unexpected error: \(error)")
    }
}


func registerWithOptional(id: String, name: String, mark: Int) -> Student? {
    return try? registerStudent(id: id, name: name, mark: mark)
}

func registerWithResult(id: String, name: String, mark: Int) -> Result<Student, ValidationError> {
    guard !name.trimmingCharacters(in: .whitespaces).isEmpty else {
        return .failure(.emptyName)
    }
    guard id.count >= 2, id.first == "S", id.dropFirst().allSatisfy({ $0.isNumber }) else {
        return .failure(.invalidID(id))
    }
    guard mark >= 0 && mark <= 100 else {
        return .failure(.invalidMark(mark))
    }
    return .success(Student(id: id, name: name, mark: mark))
}


print("=== Task 1 & 2: Throwing Registration ===")

let s1 = try! registerStudent(id: "S101", name: "Shyam", mark: 88)
assert(s1.name == "Shyam", "Valid registration failed")
assert(s1.id == "S101", "ID mismatch")
assert(s1.mark == 88, "Mark mismatch")
print("Registered: \(s1.name) [\(s1.id)] mark \(s1.mark)")

print("")
print("=== Task 3: do/catch Error Handling ===")

handleRegistration(id: "S102", name: "Amit", mark: 76)
handleRegistration(id: "S103", name: "", mark: 50)
handleRegistration(id: "XYZ", name: "Priya", mark: 60)
handleRegistration(id: "S104", name: "Ravi", mark: 150)

print("")
print("=== Task 4: throws vs Optional vs Result ===")

print("")
print("--- throws approach ---")
do {
    let s = try registerStudent(id: "S200", name: "Neha", mark: 95)
    print("throws -> Success: \(s.name)")
} catch {
    print("throws -> Error: \(error)")
}
do {
    _ = try registerStudent(id: "S201", name: "", mark: 50)
} catch {
    print("throws -> Error: \(error)")
}

print("")
print("--- Optional approach ---")
let opt1 = registerWithOptional(id: "S300", name: "Kiran", mark: 80)
print("Optional -> \(opt1 != nil ? "Got \(opt1!.name)" : "nil (no detail on why)")")
let opt2 = registerWithOptional(id: "BAD", name: "Test", mark: 50)
print("Optional -> \(opt2 != nil ? "Got \(opt2!.name)" : "nil (no detail on why)")")

print("")
print("--- Result approach ---")
let res1 = registerWithResult(id: "S400", name: "Meera", mark: 91)
switch res1 {
case .success(let s):
    print("Result -> Success: \(s.name)")
case .failure(let e):
    print("Result -> Failure: \(e)")
}
let res2 = registerWithResult(id: "S401", name: "Dev", mark: -5)
switch res2 {
case .success(let s):
    print("Result -> Success: \(s.name)")
case .failure(let e):
    print("Result -> Failure: \(e)")
}

print("")
print("throws: caller must handle with do/catch; full error info available.")
print("Optional: simple but loses error details; best when failure reason is obvious.")
print("Result: encodes success/failure in return type; no need for do/catch; ideal for async or deferred handling.")

print("")
print("=== Task 5: App Does Not Crash for Invalid Input ===")

var crashed = false

handleRegistration(id: "", name: "", mark: -1)
handleRegistration(id: "123", name: "   ", mark: 200)
handleRegistration(id: "SABCD", name: "Valid", mark: 50)
handleRegistration(id: "S", name: "Solo", mark: 0)

let badInputs: [(String, String, Int)] = [
    ("", "", -100),
    ("S", "A", 101),
    ("ABC", "Name", 50),
    ("S999", "", 75),
    ("S55", "OK", -1)
]

for (id, name, mark) in badInputs {
    let result = registerWithResult(id: id, name: name, mark: mark)
    switch result {
    case .success:
        crashed = true
    case .failure:
        break
    }
}
assert(!crashed, "Invalid inputs should never produce a success")

assert(registerWithOptional(id: "", name: "", mark: 0) == nil, "Empty inputs should return nil")
assert(registerWithOptional(id: "S1", name: "Test", mark: 100) != nil, "Valid input should succeed")
assert(registerWithOptional(id: "S1", name: "Test", mark: 101) == nil, "Mark 101 should fail")

var caughtEmpty = false
var caughtBadMark = false
var caughtBadID = false

do { _ = try registerStudent(id: "S1", name: "", mark: 50) }
catch ValidationError.emptyName { caughtEmpty = true }
catch {}

do { _ = try registerStudent(id: "S1", name: "A", mark: 999) }
catch ValidationError.invalidMark { caughtBadMark = true }
catch {}

do { _ = try registerStudent(id: "NOPE", name: "A", mark: 50) }
catch ValidationError.invalidID { caughtBadID = true }
catch {}

assert(caughtEmpty, "emptyName error not caught")
assert(caughtBadMark, "invalidMark error not caught")
assert(caughtBadID, "invalidID error not caught")

print("")
print("All invalid inputs handled gracefully. No crashes.")
print("All assertions passed.")
