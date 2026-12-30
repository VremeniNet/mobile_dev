class Animal {
    let name: String
    private(set) var age: Int = 0
    private(set) var daysWithoutFood: Int = 0

    init(name: String) {
        self.name = name
    }

    var description: String {
        "\(name), возраст: \(age), дней без еды: \(daysWithoutFood)"
    }

    var maxAge: Int {
        10
    }

    var isAlive: Bool {
        age < maxAge && daysWithoutFood < 3
    }

    func makeSound() -> String {
        "..."
    }

    func eat() {
        daysWithoutFood = 0
    }

    func growOlder() {
        age += 1
        daysWithoutFood += 1
    }

    func makeBaby() -> Animal {
        Animal(name: "Малыш")
    }
}

class Rabbit: Animal {
    override var maxAge: Int { 12 }

    override func makeSound() -> String {
        "Фыр-фыр"
    }

    override func makeBaby() -> Animal {
        Rabbit(name: "Крольчонок")
    }
}

class Parrot: Animal {
    override var maxAge: Int { 15 }

    override func makeSound() -> String {
        "Привет!"
    }

    override func makeBaby() -> Animal {
        Parrot(name: "Попугайчик")
    }
}

class Turtle: Animal {
    override var maxAge: Int { 20 }

    override func makeSound() -> String {
        "Тишина — тоже ответ"
    }

    override func makeBaby() -> Animal {
        Turtle(name: "Черепашонок")
    }
}

class Fox: Animal {
    override var maxAge: Int { 14 }

    override func makeSound() -> String {
        "Тяв-тяв"
    }

    override func makeBaby() -> Animal {
        Fox(name: "Лисёнок")
    }
}

class Cat: Animal {
    override var maxAge: Int { 16 }

    override func makeSound() -> String {
        "Мяу"
    }

    override func makeBaby() -> Animal {
        Cat(name: "Котёнок")
    }
}

enum DailyAction: Int {
    case eat = 1
    case rest = 2
    case birth = 3
}

struct SimulationResult {
    let days: Int
    let initialCount: Int
    let births: Int
    let deaths: Int
    let remaining: Int

    var isBalanced: Bool {
        initialCount + births - deaths == remaining
    }
}

class Zoo {
    private(set) var animals: [Animal] = []
    private(set) var totalBirths: Int = 0
    private(set) var totalDeaths: Int = 0

    func add(animal: Animal) {
        if animal.isAlive && animals.count < 30 {
            animals.append(animal)
        }
    }

    func showAnimals() {
        for animal in animals {
            print("\(animal.description). Звук: \(animal.makeSound())")
        }
    }

    func liveOneDay(
        forcedAction: Int? = nil,
        allowBirths: Bool = true,
        verbose: Bool = true
    ) {
        let todayAnimals = animals
        var babies: [Animal] = []
        let maxAction = allowBirths ? 3 : 2

        func log(_ message: String) {
            if verbose {
                print(message)
            }
        }

        for animal in todayAnimals {
            let actionNumber = forcedAction ?? Int.random(in: 1...maxAction)
            guard (1...maxAction).contains(actionNumber),
                  let action = DailyAction(rawValue: actionNumber) else {
                preconditionFailure("Недопустимый номер действия")
            }

            switch action {
            case .eat:
                animal.eat()
                log("\(animal.name): ест")

            case .rest:
                log("\(animal.name): отдыхает")

            case .birth:
                if animal.age >= 2 &&
                    animal.daysWithoutFood <= 1 &&
                    todayAnimals.count + babies.count < 30 {
                    let baby = animal.makeBaby()
                    babies.append(baby)
                    log("\(animal.name): рождение — \(baby.name)")
                } else {
                    log("\(animal.name): попытка рождения не удалась")
                }
            }

            animal.growOlder()
        }

        let deadAnimals = animals.filter { !$0.isAlive }

        for animal in deadAnimals {
            log("Умер: \(animal.name)")
        }

        animals.removeAll { !$0.isAlive }
        animals.append(contentsOf: babies)

        totalBirths += babies.count
        totalDeaths += deadAnimals.count

        log("Осталось животных: \(animals.count)")
    }

    @discardableResult
    func run(
        maxDays: Int = 30,
        allowBirths: Bool = true,
        verbose: Bool = true
    ) -> SimulationResult {
        let initialCount = animals.count
        let initialBirths = totalBirths
        let initialDeaths = totalDeaths
        var days = 0

        while days < maxDays && !animals.isEmpty {
            days += 1

            if verbose {
                print("\nДень \(days)")
            }

            liveOneDay(allowBirths: allowBirths, verbose: verbose)
        }

        let result = SimulationResult(
            days: days,
            initialCount: initialCount,
            births: totalBirths - initialBirths,
            deaths: totalDeaths - initialDeaths,
            remaining: animals.count
        )

        if verbose {
            if animals.isEmpty {
                print("\nЗоопарк опустел.")
            }

            print("\nИтоги за \(result.days) дней:")
            print("Начальное количество: \(result.initialCount)")
            print("Рождений: \(result.births)")
            print("Смертей: \(result.deaths)")
            print("Осталось животных: \(result.remaining)")
            print("Баланс: \(result.initialCount) + \(result.births) - \(result.deaths) = \(result.remaining)")
            print("Баланс верен: \(result.isBalanced)")
        }

        precondition(result.isBalanced, "Нарушен баланс популяции")
        return result
    }
}

func makeZoo() -> Zoo {
    let zoo = Zoo()
    let animals: [Animal] = [
        Rabbit(name: "Снежок"),
        Rabbit(name: "Пушок"),
        Parrot(name: "Кеша"),
        Parrot(name: "Рио"),
        Turtle(name: "Тортила"),
        Turtle(name: "Лео"),
        Fox(name: "Рыжик"),
        Fox(name: "Алиса"),
        Cat(name: "Барсик"),
        Cat(name: "Мурка")
    ]

    for animal in animals {
        zoo.add(animal: animal)
    }

    return zoo
}

func check(_ condition: Bool, _ message: String) {
    precondition(condition, "Ошибка проверки: \(message)")
    print("[OK] \(message)")
}

func growWithFood(_ animal: Animal, days: Int) {
    for _ in 0..<days {
        animal.eat()
        animal.growOlder()
    }
    animal.eat()
}

func runChecks() {
    let animal = Animal(name: "Тестовое животное")
    animal.growOlder()
    check(animal.age == 1 && animal.daysWithoutFood == 1,
          "Возраст и голод увеличиваются")
    animal.eat()
    check(animal.daysWithoutFood == 0, "Еда сбрасывает голод")

    let hungry = Rabbit(name: "Голодный кролик")
    hungry.growOlder()
    hungry.growOlder()
    check(hungry.isAlive, "Два дня без еды — животное живо")
    hungry.growOlder()
    check(!hungry.isAlive && hungry.daysWithoutFood == 3,
          "Смерть на третий день без еды")

    let fed = Rabbit(name: "Накормленный кролик")
    fed.growOlder()
    fed.growOlder()
    fed.eat()
    fed.growOlder()
    check(fed.isAlive && fed.daysWithoutFood == 1,
          "Кормление перед третьим днём спасает животное")

    let old = Turtle(name: "Старая черепаха")
    growWithFood(old, days: old.maxAge - 1)
    check(old.isAlive, "До предельного возраста животное живо")
    old.growOlder()
    check(old.age == old.maxAge && !old.isAlive,
          "Смерть при age == maxAge")

    let manualZoo = Zoo()
    let manualAnimal = Cat(name: "Васька")
    manualZoo.add(animal: manualAnimal)
    manualZoo.liveOneDay(forcedAction: 1, allowBirths: false, verbose: false)
    check(manualAnimal.age == 1 && manualAnimal.daysWithoutFood == 1,
          "Ручной день: после еды и старения голод равен 1")

    let youngZoo = Zoo()
    youngZoo.add(animal: Rabbit(name: "Молодой кролик"))
    youngZoo.liveOneDay(forcedAction: 3, verbose: false)
    check(youngZoo.totalBirths == 0 && youngZoo.animals.count == 1,
          "Незрелое животное не рождает")

    let hungryZoo = Zoo()
    let hungryParent = Fox(name: "Голодная лиса")
    hungryParent.growOlder()
    hungryParent.growOlder()
    hungryZoo.add(animal: hungryParent)
    hungryZoo.liveOneDay(forcedAction: 3, verbose: false)
    check(hungryZoo.totalBirths == 0 && hungryZoo.totalDeaths == 1,
          "Голодный родитель не рождает")

    let parents: [Animal] = [
        Animal(name: "Животное"),
        Rabbit(name: "Кролик"),
        Parrot(name: "Попугай"),
        Turtle(name: "Черепаха"),
        Fox(name: "Лиса"),
        Cat(name: "Кошка")
    ]

    for parent in parents {
        let baby = parent.makeBaby()
        check(type(of: baby) == type(of: parent) &&
              baby.age == 0 && baby.daysWithoutFood == 0,
              "Малыш вида \(type(of: parent)) имеет правильный класс и начальные значения")
    }

    let babyZoo = Zoo()
    let mother = Rabbit(name: "Взрослый кролик")
    growWithFood(mother, days: 1)
    mother.growOlder()
    babyZoo.add(animal: mother)
    babyZoo.liveOneDay(forcedAction: 3, verbose: false)
    check(babyZoo.totalBirths == 1 && babyZoo.animals.count == 2,
          "Зрелый родитель с голодом 1 рождает одного малыша")

    guard let baby = babyZoo.animals.last else {
        preconditionFailure("Малыш не найден")
    }
    check(baby is Rabbit && baby.age == 0 && baby.daysWithoutFood == 0,
          "Малыш не действует и не стареет в день рождения")

    let fullZoo = Zoo()
    for number in 1...29 {
        let rabbit = Rabbit(name: "Кролик \(number)")
        growWithFood(rabbit, days: 2)
        fullZoo.add(animal: rabbit)
    }
    fullZoo.liveOneDay(forcedAction: 3, verbose: false)
    check(fullZoo.animals.count == 30 && fullZoo.totalBirths == 1,
          "Популяция не превышает 30 животных")
    fullZoo.liveOneDay(forcedAction: 3, verbose: false)
    check(fullZoo.animals.count == 30 && fullZoo.totalBirths == 1,
          "При заполнении зоопарка новые рождения запрещены")

    let roomZoo = Zoo()
    let dying = Rabbit(name: "Старый кролик")
    growWithFood(dying, days: dying.maxAge - 1)
    roomZoo.add(animal: dying)
    for number in 1...29 {
        let rabbit = Rabbit(name: "Кролик \(number)")
        growWithFood(rabbit, days: 2)
        roomZoo.add(animal: rabbit)
    }
    roomZoo.liveOneDay(forcedAction: 3, verbose: false)
    check(roomZoo.animals.count == 29 && roomZoo.totalBirths == 0 &&
          roomZoo.totalDeaths == 1,
          "Место умершего нельзя использовать в этот же день")
    roomZoo.liveOneDay(forcedAction: 3, verbose: false)
    check(roomZoo.animals.count == 30 && roomZoo.totalBirths == 1,
          "Освободившееся место доступно на следующий день")

    let lastDayZoo = Zoo()
    let oldParent = Rabbit(name: "Пожилой кролик")
    growWithFood(oldParent, days: oldParent.maxAge - 1)
    lastDayZoo.add(animal: oldParent)
    lastDayZoo.liveOneDay(forcedAction: 3, verbose: false)
    check(lastDayZoo.totalBirths == 1 && lastDayZoo.totalDeaths == 1 &&
          lastDayZoo.animals.count == 1 && lastDayZoo.animals[0].age == 0,
          "Смерть родителя не отменяет состоявшееся рождение")

    let emptyZoo = Zoo()
    let result = emptyZoo.run(maxDays: 30, verbose: false)
    check(result.days == 0 && result.remaining == 0 && result.isBalanced,
          "Пустой зоопарк завершает работу сразу")

    let extinctZoo = Zoo()
    let lastAnimal = Animal(name: "Последнее животное")
    growWithFood(lastAnimal, days: lastAnimal.maxAge - 1)
    extinctZoo.add(animal: lastAnimal)
    let extinction = extinctZoo.run(maxDays: 30, allowBirths: false, verbose: false)
    check(extinction.days == 1 && extinction.deaths == 1 &&
          extinction.remaining == 0 && extinction.isBalanced,
          "Вымерший зоопарк завершает работу досрочно")
}

print("=== Этап 1. Одно животное ===")
let example = Animal(name: "Зверёк")
print(example.description)
print("Звук: \(example.makeSound())")
example.growOlder()
print(example.description)
example.eat()
print(example.description)

print("\n=== Проверки модели и граничных условий ===")
runChecks()

print("\n=== Этап 5. До 10 дней без рождений ===")
let trainingZoo = makeZoo()
trainingZoo.run(maxDays: 10, allowBirths: false)

print("\n=== Этап 7. Итоговая симуляция ===")
let zoo = makeZoo()
print("Начальная популяция:")
zoo.showAnimals()
zoo.run(maxDays: 30)
