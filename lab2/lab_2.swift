// Лабораторная работа № 2
// Базовые конструкции Swift: типы данных, строки, арифметика и логика
// Выполнил: Желанов Даниил Вячеславович, группа P4150

import Foundation

// Задание 1. Сборка сообщения из нескольких строк
print("\nЗадание 1")

let firstPart = "Swift makes"
let secondPart = "sense"

print(firstPart + " " + secondPart + "!")
print("\(firstPart) \(secondPart)!")


// Задание 2. Возраст и количество прожитых дней
print("\nЗадание 2")

let currentAge = 24
let ageAfterSevenYears = currentAge + 7
let averageDaysInYear = 365.2425

let estimatedDaysPassed: Float = Float(ageAfterSevenYears) * Float(averageDaysInYear)

print("Сейчас мне \(currentAge) лет. Через 7 лет мне будет \(ageAfterSevenYears) лет. К этому моменту с рождения пройдет примерно \(Int(estimatedDaysPassed)) дней.")


// Задание 3. Работа с Float и Double
print("\nЗадание 3")

let firstNumber: Float = 7.25
let secondNumber: Float = 18.6

let sumAsFloat: Double = Double(firstNumber + secondNumber)
let sumAsDouble: Double = Double(firstNumber) + Double(secondNumber)

print("Сложение в Float: \(sumAsFloat)")
print("Сложение в Double: \(sumAsDouble)")
print("Результаты равны: \(sumAsFloat == sumAsDouble)")


// Задание 4. Прямоугольный треугольник
print("\nЗадание 4")

let ab = 9.0
let bc = 12.0

let hypotenuse = sqrt(ab * ab + bc * bc)
let area = ab * bc / 2
let perimeter = ab + bc + hypotenuse

print("Гипотенуза: \(hypotenuse)")
print("Площадь: \(area)")
print("Периметр: \(perimeter)")


// Задание 5. Целочисленное деление
print("\nЗадание 5")

let totalItems = 25
let boxesCount = 6

let itemsPerBox = totalItems / boxesCount
let remainder = totalItems % boxesCount

print("При распределении \(totalItems) элементов по \(boxesCount) коробкам в каждую попадет \(itemsPerBox), останется \(remainder).")
print("\(totalItems) / \(boxesCount) = \(itemsPerBox) \(remainder)/\(boxesCount)")


// Задание 6. Сколько времени прошло с указанной даты
print("\nЗадание 6")

let startDay = 15
let startMonth = 5
let startYear = 2023

let currentDay = 17
let currentMonth = 9
let currentYear = 2026

let daysInMonth = 30
let monthsInYear = 12
let daysInYear = daysInMonth * monthsInYear

let startDateInDays = startYear * daysInYear + (startMonth - 1) * daysInMonth + (startDay - 1)
let currentDateInDays = currentYear * daysInYear + (currentMonth - 1) * daysInMonth + (currentDay - 1)

let totalDaysPassed = currentDateInDays - startDateInDays

let years = totalDaysPassed / daysInYear
let months = (totalDaysPassed % daysInYear) / daysInMonth
let days = totalDaysPassed % daysInMonth

let hoursInDay = 24
let minutesInHour = 60
let secondsInMinute = 60
let seconds = totalDaysPassed * hoursInDay * minutesInHour * secondsInMinute

print("С указанной даты прошло: \(years) лет, \(months) месяцев, \(days) дней и \(seconds) секунд.")


// Задание 7. Определение квартала
print("\nЗадание 7")

for month in [currentMonth, 0, -2, 13, 27] {
    print("Месяц: \(month)")

    if month < 1 || month > 12 {
        print("Ошибка: номер месяца должен находиться в диапазоне от 1 до 12.")
    } else if month <= 3 {
        print("I квартал")
    } else if month <= 6 {
        print("II квартал")
    } else if month <= 9 {
        print("III квартал")
    } else {
        print("IV квартал")
    }
}


// Задание 8. Математическая функция
print("\nЗадание 8")

let cosine: Double = cos(2.0)

let roundedCosine = round(cosine * 10000) / 10000
let formattedCosine = String(format: "%.4f", cosine)

print("Округление с помощью round: \(roundedCosine)")
print("Форматированный вывод: \(formattedCosine)")


// Задание 9. Информация об устройстве
print("\nЗадание 9")

let device = (model: "iPhone 15", releaseYear: 2023, storage: 128)

print("Модель: \(device.model)")
print("Год выпуска: \(device.releaseYear)")
print("Память: \(device.storage) ГБ")

print("Устройство: \(device.model), год выпуска: \(device.releaseYear), память: \(device.storage) ГБ.")


// Задание 10. Доступ в лабораторию
print("\nЗадание 10")

var hasStudentID = false
var hasScheduledClass = false
var safetyBriefingPassed = false
var isInstructor = false

let accessScenarios = [
    (true, true, true, false),
    (true, false, true, false),
    (true, true, false, false),
    (true, false, false, true),
    (false, true, true, true),
    (false, true, true, false)
]

for scenario in accessScenarios {
    hasStudentID = scenario.0
    hasScheduledClass = scenario.1
    safetyBriefingPassed = scenario.2
    isInstructor = scenario.3

    let canEnterLab = hasStudentID && (isInstructor || (hasScheduledClass && safetyBriefingPassed))

    print("ID: \(hasStudentID), занятие: \(hasScheduledClass), инструктаж: \(safetyBriefingPassed), преподаватель: \(isInstructor)")
    print("Доступ разрешен: \(canEnterLab)")
}


// Задание 11. Поиск ошибки в условии (дополнительное)
print("\nЗадание 11")

for month in [-1, 1, 4, 9, 12, 13, 15] {
    print("Месяц: \(month)")

    if month < 1 || month > 12 {
        print("Некорректный номер месяца")
    } else if month <= 3 {
        print("Первый квартал")
    } else if month <= 6 {
        print("Второй квартал")
    } else if month <= 9 {
        print("Третий квартал")
    } else {
        print("Четвертый квартал")
    }
}
