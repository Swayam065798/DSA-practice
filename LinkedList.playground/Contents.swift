import Cocoa

var greeting = "Hello, playground"
// dynamic array
var storage: [Int?] = []
var count = 0
let val = 10
// index 0 doesn't exist as the storage has no elements
//storage[count] = val
storage.append(val)
count += 1
print(storage ?? [Int()])

// dynmaic size array
var storagge: [Int?] = Array(repeating: nil, count: 4)
print(storagge)
