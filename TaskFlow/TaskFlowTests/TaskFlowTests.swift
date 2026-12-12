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
    
    // MARK: Class #2 -- TDD
    
    /// Live demo - Default priority
    func test_addTask_defaultPriorityIsMedium() {
        viewModel.addTask(title: "Task A")
        XCTAssertEqual(viewModel.tasks[0].priority, .medium)
    }
    
    /// Exercise #1 - Priority on creation
    func test_addTask_withHighPriority_storesPriority() {
        viewModel.addTask(title: "Task A", priority: .high)
        XCTAssertEqual(viewModel.tasks[0].priority, .high)
    }
    
    /// Exercise #2 - Filtering by priority
    func test_tasks_forPriority_returnsOnlyMatchingTasks() {
        viewModel.addTask(title: "Task low", priority: .low)
        viewModel.addTask(title: "Task high", priority: .high)
        viewModel.addTask(title: "Task high", priority: .high)
        
        XCTAssertEqual(viewModel.tasks(for: .high).count, 2)
        XCTAssert(viewModel.tasks(for: .high).allSatisfy { $0.priority == .high})
    }
    
    /// Exercise #3 - Sorting by priority
    func test_taskSortedByPriority_returnsHighFirst() {
        viewModel.addTask(title: "Task A", priority: .low)
        viewModel.addTask(title: "Task B", priority: .medium)
        viewModel.addTask(title: "Task C", priority: .high)
        
        let sorted = viewModel.tasksSortedByPriority
        
        XCTAssertEqual(sorted[0].priority, .high)
        XCTAssertEqual(sorted[1].priority, .medium)
        XCTAssertEqual(sorted[2].priority, .low)
    }
    
    /// Exercise #4 - Favorite by default
    func test_addTask_defaultFavoriteFalse() {
        viewModel.addTask(title: "Task A", priority: .medium)
        XCTAssertFalse(viewModel.tasks[0].isFavorite)
    }
    
    /// Exercise #5 - Marking a favorite
    func test_toggleFavorite_setsIsFavoriteTrue() {
        viewModel.addTask(title: "Task A", priority: .medium)
        let id = viewModel.tasks[0].id
        
        viewModel.toggleFavorite(id: id)
        
        XCTAssertTrue(viewModel.tasks[0].isFavorite)
    }
    
    /// Exercise #6 - A test that passes immediately
    func test_toggleFavorite_setsIsFavoriteFalse() {
        viewModel.addTask(title: "Task A", priority: .medium)
        let id = viewModel.tasks[0].id
        
        viewModel.toggleFavorite(id: id)
        viewModel.toggleFavorite(id: id)
        
        XCTAssertFalse(viewModel.tasks[0].isFavorite)
    }
    
    /// Exercise #7 - Listing favorites
    func test_favoriteTasks_returnsOnlyFavorites() {
        viewModel.addTask(title: "Task A", priority: .medium)
        viewModel.addTask(title: "Task B", priority: .medium)
        let starredId = viewModel.tasks[1].id
        
        viewModel.toggleFavorite(id: starredId)
        
        XCTAssertEqual(viewModel.favoriteTasks.count, 1)
        XCTAssertEqual(viewModel.favoriteTasks.first?.title, "Task B")
    }
    
    // MARK: Class #3 - Mocks Stubs DI
    
    /// Test - Live Demo Stub
    func test_loadTasks_returnsStubbedTasks() {
        // Arrange
        let viewModel = TaskListViewModel(service: StubTaskService())
        
        // Act
        viewModel.loadTasks()
        
        // Assert
        XCTAssertEqual(viewModel.tasks.count, 3)
    }
    
    /// Test - Live Demo Stub
    func test_loadTasks_withCustomStubbedData_returnsThatData() {
        let customTasks = [TaskItem(title: "Only one task", priority: .high)]
        let viewModel = TaskListViewModel(service: StubTaskService(stubbedTasks: customTasks))
        
        viewModel.loadTasks()
        
        XCTAssertEqual(viewModel.tasks.first?.title, "Only one task")
    }
    
    /// Test - Live Mock
    func test_removeTasks_callsServiceDeleteExactlyOne() {
        let mockService = MockTaskService(tasksToReturn: [TaskItem(title: "Sample", priority: .medium)])
        let viewModel = TaskListViewModel(service: mockService)
        
        viewModel.loadTasks()
        viewModel.removeTask(at: 0)
        
        XCTAssertEqual(mockService.deleteCallCount, 1)
    }
}
