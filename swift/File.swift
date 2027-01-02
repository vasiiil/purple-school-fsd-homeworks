do {
	let count = 154
	let apples = count % 100 >= 5 && count % 100 <= 20 ? "яблок" : count % 10 == 1 ? "яблоко" : count % 10 >= 2 && count % 10 <= 4 ? "яблока" : "яблок"
	let result = "В корзине \(count) \(apples)"
	print(result)
}

do {
	let array: [Int] = [1, 8, 4, 10, -254, 800, 1005, 12, -2, 32]
	print(array.isEmpty ? "" : array.max()! - array.min()!)
}

do {
	let count = 154
	var apples: String
	if count % 100 >= 5 && count % 100 <= 20 {
		apples = "яблок"
	} else if count % 10 == 1 {
		apples = "яблоко"
	} else if count % 10 >= 2 && count % 10 <= 4 {
		apples = "яблока"
	} else {
		apples = "яблок"
	}
	print("В корзине \(count) \(apples)")
}

do {
	func getTextSize(str: String, completion: (Int) -> Void) {
		completion(str.count)
	}
	
	getTextSize(str: "Привет!") { length in
		print("Длина строки: \(length)")
	}
}

do {
	let numbers = [
		[[1, 2, 3, 4]],
		[[5, 6, 7, 8]],
		[[9, 10]],
	]
    
	let result = numbers.flatMap { $0 }.flatMap { $0 }.reduce(0) { $0 + $1 }
	print(result)
}

do {
	 class Circle {
			private var radius: Int
			
			init(radius: Int) {
					self.radius = radius
			}
			
			public func area() -> Double {
					return Double.pi * pow(Double(self.radius), 2.0)
			}
	}
	
	let circle = Circle(radius: 10)
	let area = circle.area()
	print(area)
}

do {
	enum AdultError: Error {
		case NotAdult
	}

	func verifyAge(_ age: UInt) throws -> Bool {
		if age < 18 {
			throw AdultError.NotAdult
		}

		return true
	}

	print((try? verifyAge(20)) ?? false)
	print((try? verifyAge(15)) ?? false)
}