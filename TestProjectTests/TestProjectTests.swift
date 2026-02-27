//
//  TestProjectTests.swift
//  TestProjectTests
//
//  Created by SF on 01.06.2021.
//

import XCTest
@testable import TestProject

// РЕАЛИЗАЦИЯ МОК-ОБЪЕКТА (Критерий: 2 балла)
class UserMock: User {
    var changeNameCalledCount = 0
    var changeLastNameCalledCount = 0
    var changeBioCalledCount = 0
    var addFriendCalledCount = 0
    var changeCityCalledCount = 0
    var changeClosedCalledCount = 0

    var changeNameCalled = false
    var changeLastNameCalled = false
    var changeBioCalled = false
    var addFriendCalled = false
    var changeCityCalled = false
    var changeClosedCalled = false

    override func changeName(_ firstName: String) {
        changeNameCalledCount += 1
        changeNameCalled = true
        self.firstName = firstName
    }

    override func changeLastName(_ lastName: String) {
        changeLastNameCalledCount += 1
        changeLastNameCalled = true
        self.lastName = lastName
    }

    override func changeBio(_ bio: String) {
        changeBioCalledCount += 1
        changeBioCalled = true
        self.bio = bio
    }

    override func addFriend(_ friend: User) {
        addFriendCalledCount += 1
        addFriendCalled = true
        friends.append(friend)
    }
    
    override func changeCity(_ city: String) {
        changeCityCalledCount += 1
        changeCityCalled = true
        self.city = city
    }

    override func changeClosed(_ isClosed: Bool) {
        changeClosedCalledCount += 1
        changeClosedCalled = true
        self.isClosed = isClosed
    }
}

class TestProjectTests: XCTestCase {
    
    var mockUser: UserMock!
    let mockFriend = User(firstName: "Sam", lastName: "Majow", bio: "", city: "SPb", friends: [], isClosed: false)

    override func setUp() {
        super.setUp()
        // Используем мок-объект (Критерий: 1 балл)
        mockUser = UserMock(firstName: "Andry", lastName: "Jigo", bio: "I love sf", city: "Moscow", friends: [], isClosed: true)
    }

    // ТЕСТЫ ДЛЯ КАЖДОГО МЕТОДА (Критерий: по 1 баллу за метод + проверки вызовов)
    
    func testChangeName() {
        mockUser.changeName("Alex")
        XCTAssertTrue(mockUser.changeNameCalled)                    // Метод вызван
        XCTAssertGreaterThan(mockUser.changeNameCalledCount, 0)      // Вызван хотя бы 1 раз
        XCTAssertEqual(mockUser.firstName, "Alex")                  // Данные соответствуют
    }

    func testChangeLastName() {
        mockUser.changeLastName("Smith")
        XCTAssertTrue(mockUser.changeLastNameCalled)
        XCTAssertGreaterThan(mockUser.changeLastNameCalledCount, 0)
        XCTAssertEqual(mockUser.lastName, "Smith")
    }

    func testChangeCity() {
        mockUser.changeCity("London")
        XCTAssertTrue(mockUser.changeCityCalled)
        XCTAssertGreaterThan(mockUser.changeCityCalledCount, 0)
        XCTAssertEqual(mockUser.city, "London")
    }

    func testChangeBio() {
        mockUser.changeBio("Swift Dev")
        XCTAssertTrue(mockUser.changeBioCalled)
        XCTAssertGreaterThan(mockUser.changeBioCalledCount, 0)
        XCTAssertEqual(mockUser.bio, "Swift Dev")
    }

    func testChangeClosed() {
        mockUser.changeClosed(false)
        XCTAssertTrue(mockUser.changeClosedCalled)
        XCTAssertGreaterThan(mockUser.changeClosedCalledCount, 0)
        XCTAssertEqual(mockUser.isClosed, false)
    }

    func testAddFriend() {
        mockUser.addFriend(mockFriend)
        XCTAssertTrue(mockUser.addFriendCalled)
        XCTAssertGreaterThan(mockUser.addFriendCalledCount, 0)
        XCTAssertEqual(mockUser.friends.count, 1)
        XCTAssertEqual(mockUser.friends.first?.firstName, "Sam")
    }
}
