// Тарас Лещишин. Лабораторна робота №2
import Foundation

enum FuelType: String {
    case petrol = "Бензин"
    case diesel = "Дизель"
    case electric = "Електро"

    var advice: String {
        switch self {
        case .electric: return "Перевірте заряд батареї."
        case .diesel, .petrol: return "Перевірте рівень пального."
        }
    }
}

struct Car {
    let brand: String
    let model: String?
    let mileage: Double?
    let fuel: FuelType

    var title: String {
        let value = model?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        return value.isEmpty ? "\(brand) (модель невідома)" : "\(brand) \(value)"
    }

    func getDetails() -> String {
        // Нульовий пробіг і відсутність показника мають різне значення.
        var distance = "пробіг не вказано"
        if let km = mileage, km.isFinite, km >= 0 {
            distance = "\(km) км"
        }
        return "\(title) • \(fuel.rawValue) • \(distance)"
    }
}

func describeCar(_ car: Car) {
    print(car.getDetails())
    print(car.fuel.advice)
}

class Person {
    let name: String
    init(name: String) { self.name = name }
}

final class Driver: Person {
    var car: Car?

    init(name: String, car: Car?) {
        self.car = car
        super.init(name: name)
    }

    func status() -> String {
        guard let car else { return "\(name) — авто не призначено" }
        return "\(name) — \(car.title)"
    }
}

let fleet = [
    Car(brand: "BMW", model: "320d", mileage: 156240, fuel: .diesel),
    Car(brand: "Nissan", model: "Leaf", mileage: 5012.5, fuel: .electric),
    Car(brand: "Toyota", model: nil, mileage: nil, fuel: .petrol)
]

for car in fleet { describeCar(car) }
let taras = Driver(name: "Тарас Лещишин", car: fleet[0])
let guest = Driver(name: "Гість", car: nil)
print(taras.status())
print(guest.status())

// Перевірки прикладів і граничних випадків.
assert(taras.status().contains("BMW 320d"))
assert(guest.status().contains("не призначено"))
assert(fleet[2].getDetails().contains("пробіг не вказано"))
assert(fleet[1].fuel.advice.contains("заряд"))
let newCar = Car(brand: "Kia", model: " ", mileage: 0, fuel: .petrol)
assert(newCar.title.contains("модель невідома"))
assert(newCar.getDetails().contains("0.0 км"))
