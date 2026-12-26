let count = 154
let apples = count % 100 >= 5 && count % 100 <= 20 ? "яблок" : count % 10 == 1 ? "яблоко" : count % 10 >= 2 && count % 10 <= 4 ? "яблока" : "яблок"
let result = "В корзине \(count) \(apples)"
print(result)

let arr: [Int] = [1, 2, 3, 4, 5, 6, 7]
print(arr.isEmpty ? "" : arr.max()! - arr.min()!)