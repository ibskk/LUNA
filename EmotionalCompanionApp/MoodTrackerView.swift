

import SwiftUI
import Charts

struct MoodTrackerView: View {
    @EnvironmentObject var appState: AppState
    @State private var showingAddMood = false
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    quickMoodEntrySection
                    
                    if !appState.moodEntries.isEmpty {
                        moodTrendSection
                        recentEntriesSection
                    } else {
                        emptyStateSection
                    }
                }
                .padding(.vertical)
            }
            .navigationTitle("Mood Tracker")
            .sheet(isPresented: $showingAddMood) {
                AddMoodView()
            }
        }
    }
    
    private var quickMoodEntrySection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("How are you feeling?")
                .font(.headline)
            
            Button(action: { showingAddMood = true }) {
                HStack {
                    Image(systemName: "plus.circle.fill")
                    Text("Log your mood")
                    Spacer()
                    Image(systemName: "chevron.right")
                }
                .padding()
                .background(
                    LinearGradient(colors: [.emberPink.opacity(0.2), .emberPeach.opacity(0.2)], startPoint: .leading, endPoint: .trailing)
                )
                .cornerRadius(12)
            }
            .foregroundColor(.emberPink)
        }
        .padding(.horizontal)
    }
    
    private var moodTrendSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Your Mood Over Time")
                .font(.headline)
                .padding(.horizontal)
            
            Chart {
                ForEach(appState.moodEntries.suffix(14)) { entry in
                    LineMark(
                        x: .value("Date", entry.timestamp),
                        y: .value("Mood", entry.moodLevel)
                    )
                    .foregroundStyle(
                        LinearGradient(colors: [.emberPink, .emberMauve], startPoint: .leading, endPoint: .trailing)
                    )
                    
                    PointMark(
                        x: .value("Date", entry.timestamp),
                        y: .value("Mood", entry.moodLevel)
                    )
                    .foregroundStyle(Color.emberPink)
                }
            }
            .frame(height: 200)
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(12)
            .padding(.horizontal)
        }
    }
    
    private var recentEntriesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Recent Entries")
                .font(.headline)
                .padding(.horizontal)
            
            ForEach(appState.moodEntries.suffix(10).reversed()) { entry in
                MoodEntryCard(entry: entry)
                    .padding(.horizontal)
            }
        }
    }
    
    private var emptyStateSection: some View {
        VStack(spacing: 16) {
            Image(systemName: "heart.text.square")
                .font(.system(size: 60))
                .foregroundColor(.secondary)
            Text("No mood entries yet")
                .font(.headline)
                .foregroundColor(.secondary)
            Text("Start tracking to see your patterns over time")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding()
        .padding(.top, 60)
    }
}

struct MoodEntryCard: View {
    let entry: MoodEntry
    
    var moodColor: Color {
        switch entry.moodLevel {
        case 5: return .green
        case 4: return .emberPeach
        case 3: return .emberPink
        case 2: return .emberMauve
        default: return .emberDark
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Circle()
                    .fill(moodColor)
                    .frame(width: 12, height: 12)
                
                Text(entry.timestamp, style: .date)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                Text(entry.timestamp, style: .time)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                Spacer()
                
                Text("Mood: \(entry.moodLevel)/5")
                    .font(.subheadline)
                    .fontWeight(.medium)
            }
            
            if !entry.emotions.isEmpty {
                HStack(spacing: 6) {
                    ForEach(entry.emotions, id: \.self) { emotion in
                        Text(emotion)
                            .font(.caption)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(moodColor.opacity(0.2))
                            .cornerRadius(8)
                    }
                }
            }
            
            if let note = entry.note, !note.isEmpty {
                Text(note)
                    .font(.body)
                    .foregroundColor(.primary)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct AddMoodView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var appState: AppState
    
    @State private var selectedMood: Int = 3
    @State private var selectedEmotions: Set<String> = []
    @State private var note: String = ""
    
    var body: some View {
        NavigationView {
            Form {
                Section {
                    VStack(spacing: 16) {
                        Text("How would you rate your mood?")
                            .font(.headline)
                        
                        HStack(spacing: 20) {
                            ForEach(1...5, id: \.self) { level in
                                Button(action: { selectedMood = level }) {
                                    VStack {
                                        Text(moodEmoji(for: level))
                                            .font(.system(size: 40))
                                        Text("\(level)")
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                    }
                                    .frame(width: 60, height: 60)
                                    .background(
                                        Group {
                                            if selectedMood == level {
                                                LinearGradient(colors: [.emberPink.opacity(0.3), .emberPeach.opacity(0.3)], startPoint: .topLeading, endPoint: .bottomTrailing)
                                            } else {
                                                LinearGradient(colors: [.clear, .clear], startPoint: .topLeading, endPoint: .bottomTrailing)
                                            }
                                        }
                                    )
                                    .cornerRadius(12)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                    .padding(.vertical)
                }
                
                Section("What emotions are you experiencing?") {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 100))], spacing: 12) {
                        ForEach(EmotionType.allCases, id: \.self) { emotion in
                            Button(action: {
                                if selectedEmotions.contains(emotion.rawValue) {
                                    selectedEmotions.remove(emotion.rawValue)
                                } else {
                                    selectedEmotions.insert(emotion.rawValue)
                                }
                            }) {
                                HStack {
                                    Text(emotion.emoji)
                                    Text(emotion.rawValue)
                                        .font(.caption)
                                }
                                .padding(.horizontal, 12)
                                .padding(.vertical, 8)
                                .background(
                                    Group {
                                        if selectedEmotions.contains(emotion.rawValue) {
                                            LinearGradient(colors: [.emberPink, .emberMauve], startPoint: .leading, endPoint: .trailing)
                                        } else {
                                            LinearGradient(colors: [Color(.systemGray6), Color(.systemGray6)], startPoint: .leading, endPoint: .trailing)
                                        }
                                    }
                                )
                                .foregroundColor(selectedEmotions.contains(emotion.rawValue) ? .white : .primary)
                                .cornerRadius(20)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.vertical, 8)
                }
                
                Section("Any notes? (Optional)") {
                    TextEditor(text: $note)
                        .frame(height: 100)
                }
            }
            .navigationTitle("Log Your Mood")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveMood()
                    }
                }
            }
        }
    }
    
    private func moodEmoji(for level: Int) -> String {
        switch level {
        case 1: return "😢"
        case 2: return "😕"
        case 3: return "😐"
        case 4: return "🙂"
        case 5: return "😄"
        default: return "😐"
        }
    }
    
    private func saveMood() {
        let entry = MoodEntry(
            moodLevel: selectedMood,
            emotions: Array(selectedEmotions),
            note: note.isEmpty ? nil : note
        )
        
        appState.addMoodEntry(entry)
        dismiss()
    }
}

struct MoodTrackerView_Previews: PreviewProvider {
    static var previews: some View {
        MoodTrackerView()
            .environmentObject(AppState())
    }
}
