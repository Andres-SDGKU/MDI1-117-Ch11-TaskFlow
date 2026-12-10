//
//  TaskFlowTests.swift
//  TaskFlowTests
//
//  Created by Andres de la Cruz on 9/30/26.
//

import XCTest
@testable import TaskFlow

final class TaskFlowTests: XCTestCase {
    
    var viewModel: TaskListViewModel!
    
    override func setUpWithError() throws {
        viewModel = TaskListViewModel()
    }
    
    /// Demo Test: Test_FunctionfromViewModel_Action or expected result
    func test_addTask_increasesTaskCount() {
        // Arrange
        
        // Act
        viewModel.addTask(title: "Buy groceries")
        
        // Assert
        XCTAssertEqual(viewModel.tasks.count, 1)
    }
    
    /// Test #2 - Remove a task
    func test_removeTask_removesCorrectItem() {
        // Arrange
        viewModel.addTask(title: "Task A")
        viewModel.addTask(title: "Task B")
        
        // Act
        viewModel.removeTask(at: 0)
        
        // Assert
        XCTAssertEqual(viewModel.tasks.count, 1)
        XCTAssertEqual(viewModel.tasks.first?.title, "Task B")
    }
    
    /// Test #3 - Toggle Completion
    func test_toggleCompletion_flipsIsCompleted() {
        // Arrange
        viewModel.addTask(title: "Task A")
        let taskId = viewModel.tasks[0].id
        XCTAssertFalse(viewModel.tasks[0].isCompleted)
        
        // Act
        viewModel.toggleCompletion(id: taskId)
        
        // Assert
        XCTAssertTrue(viewModel.tasks[0].isCompleted)
    }
    
    /// Test #4 - Blank titles
    func test_addTask_withEmptyTitle_isIgnored() {
        // Arrange
        let initialCount = viewModel.tasks.count
        
        // Act
        viewModel.addTask(title: "     ")
        
        // Assert
        XCTAssertEqual(viewModel.tasks.count, initialCount, "A blank title should not create a task")
    }
    
    /// Test #5 - Map the insertion order
    func test_addTask_multipleTasks_maintainsInsertionOrder() {
        // Arrange
        viewModel.addTask(title: "Task A")
        viewModel.addTask(title: "Task B")
        viewModel.addTask(title: "Task C")
        
        // Act
        
        // Assert
        XCTAssertEqual(viewModel.tasks.map(\.title), ["Task A", "Task B", "Task C"])
    }
}
