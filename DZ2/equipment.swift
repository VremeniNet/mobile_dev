import Foundation

enum EquipmentKind: String {
    case tent = "tent"
    case chair = "chair"
    case lamp = "lamp"
}

struct Equipment {
    let title: String
    var price: Int
    let kind: EquipmentKind

    var description: String {
        "\(title), цена: \(price), категория: \(kind.rawValue)"
    }
}

func parseEquipment(_ text: String, verbose: Bool = true) -> (items: [Equipment], errorCount: Int) {
    var items: [Equipment] = []
    var errorCount = 0

    let normalizedText = text.replacingOccurrences(of: "\r\n", with: "\n")
    let lines = normalizedText.split(separator: "\n", omittingEmptySubsequences: false)

    func reportError(_ lineNumber: Int, _ reason: String) {
        errorCount += 1
        if verbose {
            print("Строка \(lineNumber) пропущена: \(reason)")
        }
    }

    for (index, rawLine) in lines.enumerated() {
        let line = String(rawLine)
        let lineNumber = index + 1

        if line.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            continue
        }

        let parts = line.split(separator: ";", omittingEmptySubsequences: false)

        guard parts.count == 3 else {
            reportError(lineNumber, "ожидалось 3 поля, получено \(parts.count)")
            continue
        }

        let category = String(parts[0]).trimmingCharacters(in: .whitespacesAndNewlines)
        let title = String(parts[1]).trimmingCharacters(in: .whitespacesAndNewlines)
        let priceText = String(parts[2]).trimmingCharacters(in: .whitespacesAndNewlines)

        guard let kind = EquipmentKind(rawValue: category) else {
            reportError(lineNumber, "неизвестная категория «\(category)»")
            continue
        }

        guard !title.isEmpty else {
            reportError(lineNumber, "пустое название")
            continue
        }

        guard let price = Int(priceText) else {
            reportError(lineNumber, "цена «\(priceText)» не является целым числом")
            continue
        }

        guard price >= 0 else {
            reportError(lineNumber, "цена не может быть отрицательной")
            continue
        }

        items.append(Equipment(title: title, price: price, kind: kind))
    }

    return (items: items, errorCount: errorCount)
}

func calculateReport(_ items: [Equipment]) -> (totalPrice: Int, lampCount: Int, cheapItems: [Equipment]) {
    var totalPrice = 0
    var lampCount = 0
    var cheapItems: [Equipment] = []

    for item in items {
        totalPrice += item.price

        if item.kind == .lamp {
            lampCount += 1
        }

        if item.price < 1000 {
            cheapItems.append(item)
        }
    }

    return (totalPrice: totalPrice, lampCount: lampCount, cheapItems: cheapItems)
}

func showEquipment(_ items: [Equipment]) {
    if items.isEmpty {
        print("Нет записей.")
    } else {
        for item in items {
            print(item.description)
        }
    }
}

func showReport(_ items: [Equipment]) {
    let report = calculateReport(items)

    print("Предметы дешевле 1000:")
    showEquipment(report.cheapItems)

    print("Общая цена: \(report.totalPrice)")
    print("Количество ламп: \(report.lampCount)")
}

func showParsedCatalog(_ text: String) {
    let result = parseEquipment(text)

    print("Корректных записей: \(result.items.count)")
    print("Ошибочных строк: \(result.errorCount)")

    print("Каталог:")
    showEquipment(result.items)
    showReport(result.items)
}

func check(_ condition: Bool, _ message: String) {
    precondition(condition, "Ошибка проверки: \(message)")
    print("[OK] \(message)")
}

func runChecks(controlText: String) {
    let result = parseEquipment(controlText, verbose: false)
    let report = calculateReport(result.items)

    check(result.items.count == 4 && result.errorCount == 2,
          "Контрольные данные: 4 корректные записи, 2 ошибочные")
    check(report.totalPrice == 3900, "Общая цена равна 3900")
    check(report.lampCount == 2, "Количество ламп равно 2")
    check(report.cheapItems.map { $0.title } == [
        "Кресло капитана", "Лампа НЛО", "Запасная лампа"
    ], "Дешевле 1000 — кресло и две лампы")

    let invalidCases = [
        (line: "unknown;Предмет;100", label: "Неизвестная категория"),
        (line: "chair;Кресло;ошибка", label: "Нечисловая цена"),
        (line: "lamp;Лампа;-100", label: "Отрицательная цена"),
        (line: "lamp;;100", label: "Пустое название"),
        (line: "chair;Кресло", label: "Недостаточно полей"),
        (line: "tent;Палатка;500;лишнее", label: "Лишнее поле"),
        (line: "lamp;   ;100", label: "Название только из пробелов"),
        (line: "lamp;Лампа;12.5", label: "Дробная цена"),
        (line: "lamp;Лампа;", label: "Пустая цена")
    ]

    for test in invalidCases {
        let parsed = parseEquipment(test.line, verbose: true)
        check(parsed.items.isEmpty && parsed.errorCount == 1, test.label)
    }

    let empty = parseEquipment("", verbose: false)
    let emptyReport = calculateReport(empty.items)
    check(empty.items.isEmpty && empty.errorCount == 0 &&
          emptyReport.totalPrice == 0 && emptyReport.lampCount == 0 &&
          emptyReport.cheapItems.isEmpty,
          "Пустое содержимое файла обрабатывается без ошибок")

    let spaces = parseEquipment("  lamp ; Лампа ; 0  ", verbose: false)
    check(spaces.items.count == 1 && spaces.errorCount == 0 &&
          spaces.items.first?.title == "Лампа" && spaces.items.first?.price == 0,
          "Пробелы удаляются, нулевая цена допустима")

    let windowsText = "chair;Кресло;700\r\n\r\nlamp;Лампа;400\r\n"
    let windows = parseEquipment(windowsText, verbose: false)
    check(windows.items.count == 2 && windows.errorCount == 0,
          "CRLF и пустые строки поддерживаются")

    let whitespace = parseEquipment("  \n\t\n", verbose: false)
    check(whitespace.items.isEmpty && whitespace.errorCount == 0,
          "Строки только из пробелов пропускаются")

    let mixed = parseEquipment("lamp;Первая;100\nunknown;Ошибка;200\nchair;Последнее;700", verbose: false)
    check(mixed.items.count == 2 && mixed.errorCount == 1 &&
          mixed.items.last?.title == "Последнее",
          "После ошибочной строки разбор продолжается")

    let threshold = parseEquipment("lamp;Дешевая;999\nlamp;Граничная;1000", verbose: false)
    let thresholdReport = calculateReport(threshold.items)
    check(thresholdReport.cheapItems.count == 1 &&
          thresholdReport.cheapItems.first?.price == 999,
          "Цена 1000 не включается в список дешевле 1000")
}

print("=== Этап 1. Ручное создание каталога ===")

let manualItems: [Equipment] = [
    Equipment(title: "Палатка для Марса", price: 2500, kind: .tent),
    Equipment(title: "Кресло капитана", price: 700, kind: .chair),
    Equipment(title: "Лампа НЛО", price: 400, kind: .lamp)
]

showEquipment(manualItems)

print("\n=== Этап 2. Копирование структуры ===")

let original = manualItems[1]
var copiedEquipment = original
copiedEquipment.price = 500

print("Оригинал: \(original.description)")
print("Копия: \(copiedEquipment.description)")

check(original.price == 700 && copiedEquipment.price == 500 &&
      manualItems[1].price == 700,
      "Цена оригинала не изменилась")

print("\n=== Этап 3. Отчёт по ручному каталогу ===")
showReport(manualItems)

print("\n=== Этап 4. Разбор многострочной строки ===")

let controlText = """
tent;Палатка для Марса;2500
chair;Кресло капитана;700
lamp;Лампа НЛО;400
lamp;Запасная лампа;300
unknown;Что-то загадочное;100
chair;Сломанное кресло;ошибка
"""

showParsedCatalog(controlText)

print("\n=== Проверки модели и разбора строк ===")
runChecks(controlText: controlText)

print("\n=== Этап 5. Чтение каталога из файла ===")

let filePath = CommandLine.arguments.count > 1 ? CommandLine.arguments[1] : "equipment.txt"

do {
    let fileText = try String(contentsOfFile: filePath, encoding: .utf8)
    print("Файл: \(filePath)")
    showParsedCatalog(fileText)
} catch {
    print("Не удалось прочитать файл «\(filePath)»: \(error.localizedDescription)")
}
