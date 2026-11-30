//
//  ContentView.swift
//  TaskFlow
//
//  Created by Andres de la Cruz on 9/30/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = TaskListViewModel()
    @State private var newTaskTitle: String = ""
    @FocusState private var isFieldFocused: Bool

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ProgressCard(completed: viewModel.completedCount, total: viewModel.tasks.count)
                }
                .listRowInsets(EdgeInsets())
                .listRowBackground(Color.clear)

                Section("Tasks") {
                    ForEach(viewModel.tasks) { task in
                        TaskRow(task: task)
                            .contentShape(Rectangle())
                            .onTapGesture {
                                withAnimation(.snappy) {
                                    viewModel.toggleCompletion(id: task.id)
                                }
                            }
                    }
                    .onDelete { indexSet in
                        indexSet.forEach { viewModel.removeTask(at: $0) }
                    }
                }
            }
            .listStyle(.insetGrouped)
            .overlay {
                if viewModel.tasks.isEmpty {
                    ContentUnavailableView {
                        Label {
                            Text("No Tasks Yet")
                        } icon: {
                            EmptyTasksIllustration()
                        }
                    } description: {
                        Text("Add your first task below.")
                    }
                    .padding(.top, 120)
                }
            }
            .safeAreaInset(edge: .bottom) {
                addBar
            }
            .navigationTitle("TaskFlow")
            .sensoryFeedback(.success, trigger: viewModel.completedCount)
        }
        .tint(Theme.accent)
        .fontDesign(.rounded)
    }

    private var addBar: some View {
        GlassEffectContainer(spacing: 12) {
            HStack(spacing: 12) {
                TextField("New task...", text: $newTaskTitle)
                    .focused($isFieldFocused)
                    .submitLabel(.done)
                    .onSubmit(addTask)
                    .padding(.horizontal, 18)
                    .frame(height: 50)
                    .glassEffect(.regular, in: .capsule)

                Button(action: addTask) {
                    Label("Add", systemImage: "plus")
                        .font(.headline)
                        .frame(height: 36)
                }
                .buttonStyle(.glassProminent)
                .accessibilityIdentifier("add_task_button")
            }
        }
        .padding(.horizontal)
        .padding(.bottom, 8)
    }

    private func addTask() {
        withAnimation(.snappy) {
            viewModel.addTask(title: newTaskTitle)
        }
        newTaskTitle = ""
    }
}

#Preview {
    ContentView()
}
