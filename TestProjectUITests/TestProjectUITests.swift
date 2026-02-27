//
//  TestProjectUITests.swift
//  TestProjectUITests
//
//  Created by SF on 01.06.2021.
//

import XCTest

class TestProjectUITests: XCTestCase {

    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    func testUserDetailNavigationAndDataConsistency() throws {
        let app = XCUIApplication()
        app.launch()

        // 1. Находим таблицу и первую ячейку
        let tableView = app.tables.firstMatch
        XCTAssertTrue(tableView.exists)
        
        let firstCell = tableView.cells.element(boundBy: 0)
        XCTAssertTrue(firstCell.exists)
        
        // 2. Запоминаем имя из ячейки (ViewController)
        let nameInTable = firstCell.staticTexts.firstMatch.label
        
        // 3. Нажимаем на ячейку (Переход на SecondViewController)
        firstCell.tap()
        
        // 4. Проверяем, что на втором экране данные идентичны (SecondViewController)
        let fullNameLabel = app.staticTexts[nameInTable]
        XCTAssertTrue(fullNameLabel.exists, "ФИО на втором экране должно совпадать с ФИО в таблице")
        
        // Дополнительная проверка на наличие города (так как он есть в твоем profile)
        let cityLabel = app.staticTexts["Москва"]
        XCTAssertTrue(cityLabel.exists)
    }
}
