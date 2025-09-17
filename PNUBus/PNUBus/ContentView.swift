//
//  ContentView.swift
//  PNUBus
//
//  Created by 트루디 on 9/9/25.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedDay: DayType = .weekday
    @State private var selectedDirection: Direction = .toCampus
    
    private var filteredSchedules: [BusSchedule] {
        return BusSchedule.sampleData.filter {
            $0.dayType == selectedDay &&
            $0.direction == selectedDirection
        }
        .sorted { $0.timeInMinutes < $1.timeInMinutes }
    }

    init() {
        // UISegmentedControl의 배경 및 전경색 커스터마이zing
        UISegmentedControl.appearance().selectedSegmentTintColor = .darkGray
        UISegmentedControl.appearance().setTitleTextAttributes([.foregroundColor: UIColor.white], for: .selected)
        UISegmentedControl.appearance().setTitleTextAttributes([.foregroundColor: UIColor.darkGray], for: .normal)
        
        // 앱 실행 시 오늘 요일에 맞춰 기본값 설정
        let today = Calendar.current.component(.weekday, from: Date())
        if today == 1 || today == 7 {
            _selectedDay = State(initialValue: .weekend)
        } else {
            _selectedDay = State(initialValue: .weekday)
        }
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // 상단 필터 영역
                HStack {
                    Text("밀Campus")
                        .font(.title3).fontWeight(.bold)
                        .padding(.leading)
                    
                    Spacer()
                    
                    Picker("요일 선택", selection: $selectedDay) {
                        ForEach(DayType.allCases) { day in
                            Text(day.rawValue).tag(day)
                        }
                    }
                    .pickerStyle(.menu)
                    .padding(.trailing)
                }
                .padding(.vertical, 8)
                
                Picker("방향", selection: $selectedDirection) {
                    ForEach(Direction.allCases, id: \.self) { direction in
                        Text(direction.rawValue).tag(direction)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                .padding(.bottom, 10)
                
                // --- 수정된 부분: 헤더에 선택된 방향(Direction)을 전달 ---
                ScheduleHeaderView(direction: selectedDirection)
                    .padding(.horizontal)

                Divider()

                ScrollView {
                    LazyVStack(spacing: 0) {
                        if filteredSchedules.isEmpty {
                            Text("해당 조건의 버스 정보가 없습니다.")
                                .foregroundColor(.gray)
                                .padding()
                        } else {
                            ForEach(filteredSchedules) { schedule in
                                NavigationLink(destination: BusDetailView(schedule: schedule)) {
                                    HStack {
                                        // --- 수정된 부분: 데이터 행에도 선택된 방향(Direction)을 전달 ---
                                        ScheduleRowView(schedule: schedule, direction: selectedDirection)
                                        Spacer()
                                        Image(systemName: "chevron.right")
                                            .font(.footnote)
                                            .foregroundColor(.secondary)
                                    }
                                    .padding(.horizontal)
                                }
                                Divider()
                            }
                        }
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
}

// 각 열의 너비를 상수로 정의
private let firstColumnWidth: CGFloat = 80
private let timeColumnWidth: CGFloat = 55

// --- 수정된 부분: 헤더 뷰 ---
struct ScheduleHeaderView: View {
    let direction: Direction
    
    var body: some View {
        HStack(spacing: 0) {
            Text("기점/노선")
                .frame(width: firstColumnWidth, alignment: .leading)
            
            Spacer()
            
            if direction == .toCampus {
                // 캠퍼스행일 때의 헤더
                Text("출발").frame(width: timeColumnWidth, alignment: .center)
                Text("영남루").frame(width: timeColumnWidth, alignment: .center)
                Text("밀양역").frame(width: timeColumnWidth, alignment: .center)
                Text("부산대").frame(width: timeColumnWidth, alignment: .center)
                    .padding(.trailing, 20/393 * UIScreen.main.bounds.width)
            } else {
                // 시내행일 때의 헤더 (요청하신 순서대로 변경)
                Text("출발").frame(width: timeColumnWidth, alignment: .center)
                Text("부산대").frame(width: timeColumnWidth, alignment: .center)
                Text("밀양역").frame(width: timeColumnWidth, alignment: .center)
                Text("영남루").frame(width: timeColumnWidth, alignment: .center)
                    .padding(.trailing, 20/393 * UIScreen.main.bounds.width)
            }
        }
        .font(.caption)
        .foregroundColor(.secondary)
        .padding(.vertical, 5)
    }
}

// 방향에 따라 다른 시간 순서를 보여줌
struct ScheduleRowView: View {
    let schedule: BusSchedule
    let direction: Direction
    
    var body: some View {
        HStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 2) {
                Text(schedule.departurePoint)
                    .fontWeight(.medium)
                HStack(spacing: 4) {
                    Text(schedule.routeNumber).fontWeight(.bold)
                    if let note = schedule.note {
                        Text(note)
                            .font(.caption)
                            .foregroundColor(.blue)
                    }
                }
            }
            .frame(width: firstColumnWidth, alignment: .leading)
            
            Spacer()
            
            if direction == .toCampus {
                // 캠퍼스행일 때의 시간
                Text(schedule.departureTime).frame(width: timeColumnWidth, alignment: .center)
                Text(schedule.yeongnamnuTime ?? "-").frame(width: timeColumnWidth, alignment: .center)
                Text(schedule.miryangStationTime ?? "-").frame(width: timeColumnWidth, alignment: .center)
                Text(schedule.campusTime)
                    .fontWeight(.heavy)
                    .foregroundColor(.blue)
                    .frame(width: timeColumnWidth, alignment: .center)
            } else {
                // 시내행일 때의 시간 (요청하신 순서대로 변경)
                Text(schedule.departureTime).frame(width: timeColumnWidth, alignment: .center) // 기점 출발 시간
                Text(schedule.campusTime) // 캠퍼스 출발 시간
                    .fontWeight(.heavy)
                    .foregroundColor(.green)
                    .frame(width: timeColumnWidth, alignment: .center)
                Text(schedule.miryangStationTime ?? "-").frame(width: timeColumnWidth, alignment: .center)
                Text(schedule.yeongnamnuTime ?? "-").frame(width: timeColumnWidth, alignment: .center)
            }
        }
        .font(.system(size: 15))
        .foregroundColor(.primary)
        .frame(minHeight: 50)
    }
}


// --- 상세 정보 화면 (수정 없음) ---
struct BusDetailView: View {
    let schedule: BusSchedule
    
    var body: some View {
        List {
            Section(header: Text("운행 정보")) {
                InfoRow(label: "버스 번호", value: schedule.routeNumber, icon: "bus.fill")
                InfoRow(label: "방향", value: schedule.direction.rawValue, icon: "arrow.left.arrow.right.circle")
                InfoRow(label: "운행 요일", value: schedule.dayType.rawValue, icon: "calendar")
                if let note = schedule.note {
                   InfoRow(label: "참고", value: note, icon: "info.circle")
                }
            }
            
            Section(header: Text("시간 정보")) {
                InfoRow(label: "기점 (\(schedule.departurePoint))", value: schedule.departureTime, icon: "h.circle.fill")
                InfoRow(label: "영남루", value: schedule.yeongnamnuTime ?? "-", icon: "y.circle.fill")
                InfoRow(label: "밀양역", value: schedule.miryangStationTime ?? "-", icon: "m.circle.fill")
                InfoRow(label: "부산대", value: schedule.campusTime, icon: "graduationcap.fill")
                InfoRow(label: "최종 목적지", value: schedule.destination, icon: "flag.fill")
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("상세 정보")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct InfoRow: View {
    let label: String
    let value: String
    let icon: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.gray)
                .frame(width: 25)
            Text(label)
            Spacer()
            Text(value)
                .foregroundColor(.secondary)
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
