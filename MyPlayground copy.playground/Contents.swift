import Cocoa

var greeting = "Hello, playground"

let fruits = ["Apple", "Banana", "Apple", "Orange", "Banana", "Apple"]
var counts:[String:Int] = [:]
var duplicateString: [String] = []
for fruit in fruits {
  counts[fruit, default:0] += 1
  if counts[fruit] == 2 {
    duplicateString.append(fruit)
  }
}
for (index,val) in counts.enumerated() {
    print(index, val)
}
print(duplicateString)
print(counts)

func returnCount(_ fruits: [String]) -> [String: Int] {
    var counts: [String:Int] = [:]
    for fruit in fruits {
        counts[fruit, default: 0] += 1
    }
    var duplicates: [String:Int] = [:]
    for (key,val) in counts {
        if val > 1 {
            duplicates[key] = val
        }
    }
    return duplicates
}
print(returnCount(fruits))

// swap two values using generics
func swap<T>(_ a: inout T, _ b: inout T) {
    var temp = a
    a = b
    b = temp
    print(a)
    print(b)
}
var a = 5
var b = 6
swap(&a, &b)

func countElements(nums: [Int]) -> [Int:Int] {
//    var count = nums.count
    var freq: [Int:Int] = [:]
    for i in nums {
        freq[i, default:0] += 1
    }
    var duplicates: [Int:Int] = [:]
    for(key,value) in freq {
        if  value > 1{
         duplicates[key] = value
        }
    }
    return duplicates
}

let nums = [1,1,2,3,4,5,5,6,7]
let res = countElements(nums: nums)
print(res)

for (key,val) in nums.enumerated() {
    print(key, val)
}

func firstUniqueCharacter(_ s: String) -> [Character:Int] {
    var freq: [Character:Int] = [:]
    for i in s {
        freq[i,default: 0] += 1
    }
    print(freq)
//    return freq
    var duplicates: [Character:Int] = [:]
    for (key,val) in freq {
        if val > 1 {
            duplicates[key] = val
        }
    }
    return duplicates
}

firstUniqueCharacter("Swayammm")

// implement statck
struct Stack {
    private var elements: [Int] = []
    mutating func addElement(val: Int) {
        elements.append(val)
    }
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
