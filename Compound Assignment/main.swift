import Foundation

print("Compound Operators")

func dash() -> String {
    return "----"
}
//var x = 2
//print(x)
//x = x + 1
//print(x)
//x = x - 1
//print(x)

//Examples
// 1. Calculate the n-th element of arithmetic progression
// 2. Calculate the n-th element of geometric progression
// 3. Calculate the sum of the elements a1, ... , an of an arithmetic progression
// 4. Calculate the sum of the elements a1, ... , an of a geometric progression

/// Computes the n-th element in the sequence: a1, a1 + d, a1, 2d, a1, +3d...
/// For Example The third element in the sequence
/// 1, 4, 7, 10, 13....
/// is the number 7
/// - Parameters:
///   - a1: The First element in the sequence/progression
///   - d: Difference/distance between consecutive elements
///   - n: Position
/// - Returns: The n-th element of the arithmetic progression
func arithmeticProgression(a1: Double, d: Double, n: Int) -> Double  {
     a1 + Double((n - 1)) * d
}
print(arithmeticProgression(a1: 1, d: 2, n: 1))
print(arithmeticProgression(a1: 1, d: 2, n: 2))
print(arithmeticProgression(a1: 1, d: 2, n: 3))
print(dash())
for i in 1...4{
    print(arithmeticProgression(a1: 1, d: 3, n: i))
     
    
}
print(dash())
//Exercise: Use compound operators to implement:
//Calculate 1+4+7+10 (if n=4, a1=1, d=3)
//Sn = a1 + a2 + a3 + a4 + .... + n
func sumArithmeticProgression(a1: Double, d: Double, n: Int) -> Double? {
    
    if n <= 0 {
        return nil
    }
    
    var sum: Double = 0.0
    
    for sumArithmetic in 1...n{
        sum = sum + arithmeticProgression(a1: a1, d: d, n: sumArithmetic)
    }
    return sum
}
print("Testing the function 'sum Arithmetic Progression'")
func printSumArithmeticProgression(a1: Double, d: Double, n: Int){
    if let sum = sumArithmeticProgression(a1:a1,d:d,n:n){
        print(sum)
    } else {
        print("Invalid")
    }
}
printSumArithmeticProgression(a1:1,d:3,n:4)
printSumArithmeticProgression(a1:1,d:3,n:-1)



//var sum:Double = 0
//var j:Int = 1
//while j <= 4{
//    sum = sum + arithmeticProgression(a1: 1, d: 3, n: j)
//    j = j + 1
//}
//print(sum)


//Lookup definition of geometric progression and implement functions.
// a1, a1*q, a1*q^2, a1*q^3
// 3, 3/2, 3/4, 3/8, 3/16
func geometricProgression(a1: Double, q: Double, n: Int) -> Double {
    a1 * pow(q, Double(n-1))
}
//for gProgress in 1...4{
//    print(geometricProgression(a1:1,q:2,n:gProgress))
//}

func sumGeometricProgression(a1: Double, q: Double, n: Int) -> Double? {
    if n <= 0 {
        return nil
    }
    var sum: Double = 0.0
    
    for sumGeometricProg in 1...n{
        sum = sum + geometricProgression(a1: a1, q: q, n: sumGeometricProg)
    }
    return sum
}
print("Testing 'sumGeometricProgression'")
func printGeometricProgression(a1: Double, q: Double, n: Int){
    if let sum = sumGeometricProgression(a1:a1,q:q,n:n){
        print(sum)
    } else {
        print("Invalid")
    }
}
printGeometricProgression(a1:1,q:3,n:4)
printGeometricProgression(a1:1,q:3,n:1)
printGeometricProgression(a1:1,q:3,n:0)


//Create a function that returns the product of even numbers:
// 2*4*6*8....2n
print(dash())
func evenProduct(n: Int) -> Int? {
    if n <= 0 {
        return nil
    }
    var product = 1
    for i in 1...n{
        product = product * 2 * i
    }
    return product
}

func printevenProduct(n: Int){
    if let product = evenProduct(n:n){
        print(product)
    } else {
        print("Invalid")
    }
}

printevenProduct(n:3)
