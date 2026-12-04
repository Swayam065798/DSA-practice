import UIKit

var greeting = "Hello, playground"

func stringReverse(_ str: String) -> String {
    let filteredStr = str.lowercased().filter{
        $0.isLetter || $0.isNumber
    }
    var charsArr = Array(filteredStr)
    var left = 0
    var right = charsArr.count - 1
    while left < right {
        let temp = charsArr[right]
        charsArr[left] = charsArr[right]
        charsArr[right] = temp
        left += 1
        right -= 1
    }
    return String(charsArr)
}

print(stringReverse("Hello"))



func nonRepeatingChars( str: String) -> Character {
    var freq: [Character:Int] = [:]
    // count the no. of characters in a dictionary
    for char in str {
        freq[char, default:0] += 1
    }
    //
    for char in str {
        if freq[char] == 1 {
            return char
        }
    }
    return " "
}

print(nonRepeatingChars(str: "hheeeroi"))


func uniqueCharIndex(str: String) -> Int {
    var freq: [Character: Int] = [:]
    for char in str {
        freq[char, default: 0] += 1
    }
    
    for (index, char) in str.enumerated() {
        if freq[char] == 1 {
            return index
        }
    }
    return 0
}

print(uniqueCharIndex(str: "popopn"))
print(uniqueCharIndex(str: "hargharmodiii"))
print(uniqueCharIndex(str: "paradeep"))

func containsDuplicate(nums: String) -> Bool {
    var seen: [Character: Int] = [:]
    for num in nums {
        seen[num, default:0] += 1
    }
//    for count in seen.values {
//        if count > 1{
//            return true
//        }
//    }
    for (index,value) in nums.enumerated() {
        if seen[value] == 1 {
            return true
        }
    }
    return false
}
print(containsDuplicate(nums: "bdbhdfgbdf"))

// STack implementation
print("---Stack implementaion----")
struct Stack {
    private var elements: [Int] = []
    
    // add an element
    mutating func addElement(val: Int) {
        elements.append(val)
    }
    // pop an element
    mutating func removeElement(val: Int) -> Int? {
        elements.popLast()
    }
    func peek() -> Int? {
        return elements.last
    }
    var isEmpty: Bool {
        return elements.isEmpty
    }
    var count: Int {
        return elements.count
    }
}

var ss = Stack()
ss.addElement(val: 2)
ss.addElement(val: 3)
ss.addElement(val: 4)
ss.addElement(val: 5)
print(ss.peek())

print(ss.removeElement(val: 5))
print(ss.removeElement(val: 4))
print(ss.removeElement(val: 3))
print(ss.removeElement(val: 2))
print(ss.removeElement(val: 4))

// stack implementation in string
struct GenericStack<T> {
     var elements: [T] = []
    mutating func push(element: T) {
        elements.append(element)
    }
    mutating func popElement(val: T) -> T? {
        elements.popLast()
    }
    func peek() -> T? {
        return elements.last
    }
    var isEmpty: Bool {
        return elements.isEmpty
    }
    var count: Int {
        return elements.count
    }
}

var ss1 = GenericStack<Int>()
ss1.push(element: 2)
ss1.push(element: 3)
ss1.push(element: 4)
ss1.push(element: 5)
ss1.push(element: 6)

print(ss1.elements)
print(ss1.popElement(val: 6))
print(ss1.elements)
print(ss1.popElement(val: 5))
print(ss1.elements)
print(ss1.peek())

var ss2 = GenericStack<String>()
ss2.push(element: "Swayam")
ss2.push(element: "is")
ss2.push(element: "a")
ss2.push(element: "good")
ss2.push(element: "boy")
print(ss2.elements)
print(ss2.popElement(val: "boy"))
print(ss2.elements)v
