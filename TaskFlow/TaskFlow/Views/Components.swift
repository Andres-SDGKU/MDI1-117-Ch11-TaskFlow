//
//  Components.swift
//  TaskFlow
//
//  Created by Andres de la Cruz on 11/8/26.
//

import SwiftUI

/// Header card: the "Completed: X/Y" summary and a progress ring.
struct ProgressCard: View {
    let completed: Int
    let total: Int

    private var progress: Double {
        total == 0 ? 0 : Double(completed) / Double(total)
    }

    var body: some View {
        HStack(spacing: 18) {
            VStack(alignment: .leading, spacing: 6) {
                Text(Date.now, format: .dateTime.weekday(.wide).month().day())
                    .font(.caption.weight(.semibold))
                    .textCase(.uppercase)
                    .foregroundStyle(.white.opacity(0.75))
                Text(headline)
                    .font(.title2.bold())
                    .foregroundStyle(.white)
                Text("Completed: \(completed)/\(total)")
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(.white.opacity(0.85))
                    .contentTransition(.numericText())
            }

            Spacer()

            ZStack {
                Circle()
                    .stroke(.white.opacity(0.25), lineWidth: 10)
                Circle()
                    .trim(from: 0, to: progress)
                    .stroke(.white, style: StrokeStyle(lineWidth: 10, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                    .animation(.snappy, value: progress)
                Text(progress, format: .percent.precision(.fractionLength(0)))
                    .font(.footnote.bold())
                    .monospacedDigit()
                    .foregroundStyle(.white)
                    .contentTransition(.numericText())
            }
            .frame(width: 70, height: 70)
            .accessibilityHidden(true)
        }
        .padding(20)
        .background {
            MeshBackground(colors: Theme.meshColors)
                .clipShape(.rect(cornerRadius: Theme.cornerRadius))
                .shadow(color: Theme.accent.opacity(0.35), radius: 16, y: 8)
        }
    }

    private var headline: String {
        switch (completed, total) {
        case (_, 0): "Plan your day"
        case let (c, t) where c == t: "All done!"
        default: "Keep going"
        }
    }
}

/// One task: completion circle, title and strikethrough when done.
struct TaskRow: View {
    let task: TaskItem

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                .font(.title2)
                .symbolRenderingMode(.hierarchical)
                .foregroundStyle(task.isCompleted ? Theme.accent : Color.secondary)
                .contentTransition(.symbolEffect(.replace))
                .accessibilityHidden(true)

            Text(task.title)
                .strikethrough(task.isCompleted, color: .secondary)
                .foregroundStyle(task.isCompleted ? .secondary : .primary)

            Spacer()
        }
        .padding(.vertical, 6)
    }
}

/// The app icon, used as the empty-state illustration.
struct EmptyTasksIllustration: View {
    var body: some View {
        ZStack {
            Circle()
                .fill(Theme.accent.opacity(0.12))
                .frame(width: 120, height: 120)
            Image("AppLogo")
                .resizable()
                .frame(width: 84, height: 84)
                .clipShape(.rect(cornerRadius: 19, style: .continuous))
                .shadow(color: Theme.accent.opacity(0.3), radius: 10, y: 5)
        }
        .accessibilityHidden(true)
    }
}

#Preview("Progress") {
    ProgressCard(completed: 2, total: 3)
        .padding()
        .background(Color(.systemGroupedBackground))
}

#Preview("Empty") {
    EmptyTasksIllustration()
}
