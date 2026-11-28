import Foundation


protocol Displayable {
    var displayDescription: String { get }
}


struct Student: Displayable {
    let name: String
    let grade: Double

    var displayDescription: String {
        return "\(name) — Grade: \(grade)"
    }
}


struct Course: Displayable {
    let title: String
    let credits: Int

    var displayDescription: String {
        return "\(title) (\(credits) credits)"
    }
}


extension String {
    var wordCount: Int {
        return self.split(separator: " ").count
    }
}

extension Array where Element == Double {
    var average: Double {
        guard !isEmpty else { return 0 }
        return reduce(0, +) / Double(count)
    }
}


struct Stack<T> {
    private var elements: [T] = []

    var isEmpty: Bool {
        return elements.isEmpty
    }

    var count: Int {
        return elements.count
    }

    mutating func push(_ item: T) {
        elements.append(item)
    }

    @discardableResult
    mutating func pop() -> T? {
        return elements.popLast()
    }

    func peek() -> T? {
        return elements.last
    }
}


func printDisplayInfo<T: Displayable>(_ item: T) {
    print(item.displayDescription)
}


func largestItem<T: Comparable>(_ a: T, _ b: T) -> T {
    return a > b ? a : b
}


let student = Student(name: "Shyam", grade: 92.5)
let course = Course(title: "iOS Development", credits: 4)

printDisplayInfo(student)
printDisplayInfo(course)

assert(student.displayDescription == "Shyam — Grade: 92.5", "Student displayDescription failed")
assert(course.displayDescription == "iOS Development (4 credits)", "Course displayDescription failed")

let sentence = "Swift protocols extensions and generics"
assert(sentence.wordCount == 5, "wordCount extension failed")

let grades: [Double] = [85.0, 90.0, 95.0, 100.0]
assert(grades.average == 92.5, "average extension failed")

var intStack = Stack<Int>()
assert(intStack.isEmpty == true, "isEmpty should be true for new stack")

intStack.push(10)
intStack.push(20)
intStack.push(30)

assert(intStack.peek() == 30, "peek should return 30")
assert(intStack.isEmpty == false, "isEmpty should be false after pushes")

intStack.pop()
assert(intStack.peek() == 20, "peek should return 20 after pop")

var stringStack = Stack<String>()
stringStack.push("hello")
stringStack.push("world")
assert(stringStack.peek() == "world", "string stack peek failed")
stringStack.pop()
assert(stringStack.peek() == "hello", "string stack peek after pop failed")

assert(largestItem(10, 20) == 20, "largestItem Int failed")
assert(largestItem("apple", "banana") == "banana", "largestItem String failed")

print("All assertions passed.")
print("")
print("--- Protocol Demonstration ---")
print(student.displayDescription)
print(course.displayDescription)
print("")
print("--- Extension Demonstration ---")
print("Word count of '\(sentence)': \(sentence.wordCount)")
print("Average of \(grades): \(grades.average)")
print("")
print("--- Generic Stack Demonstration ---")
var demoStack = Stack<Int>()
demoStack.push(1)
demoStack.push(2)
demoStack.push(3)
print("Pushed 1, 2, 3 -> peek: \(demoStack.peek()!)")
demoStack.pop()
print("After pop -> peek: \(demoStack.peek()!)")
print("")
print("--- Protocol-Constrained Generic ---")
print("Larger of 10 and 20: \(largestItem(10, 20))")
print("Larger of 'apple' and 'banana': \(largestItem("apple", "banana"))")
print("")
print("--- Why Extensions Cannot Replace New Types ---")
print("Extensions can add computed properties and methods to existing types,")
print("but they cannot add stored properties. When an abstraction requires its")
print("own stored state (like Stack needing an internal array), a new struct or")
print("class is necessary. Extensions augment behavior; they do not introduce")
print("independent state or identity.")
