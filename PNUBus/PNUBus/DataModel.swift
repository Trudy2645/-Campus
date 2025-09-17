//
//  DataModel.swift
//  PNUBus
//
//  Created by 트루디 on 9/9/25.
//

import Foundation

// 평일, 주말/공휴일, 방학을 구분하는 타입
enum DayType: String, CaseIterable, Identifiable {
    case weekday = "평일"
    case weekend = "주말·공휴일"
    case vacation = "방학"
    var id: String { self.rawValue }
}

// 캠퍼스행(상행), 시내행(하행)을 구분하는 타입
enum Direction: String, CaseIterable {
    case toCampus = "캠퍼스행"
    case fromCampus = "시내행"
}

// 버스 시간표 데이터 구조
struct BusSchedule: Identifiable, Hashable {
    let id = UUID()
    let dayType: DayType
    let direction: Direction
    let routeNumber: String // 버스 노선 번호
    let departurePoint: String // 출발지
    let departureTime: String // 기점 출발 시간
    let yeongnamnuTime: String? // 영남루 시간
    let miryangStationTime: String? // 밀양역 시간
    let campusTime: String // 부산대 도착/출발 시간
    let destination: String // 최종 목적지
    let note: String? // 비고 (예: 신도로, 구도로)

    // 정렬을 위해 시간을 분 단위로 변환하는 도우미
    var timeInMinutes: Int {
        let components = campusTime.split(separator: ":").map { Int($0) ?? 0 }
        return components[0] * 60 + components[1]
    }
}


// --- 전체 시간표 데이터 (모든 경유지 시간 포함) ---
extension BusSchedule {
    static let sampleData: [BusSchedule] = [
        // MARK: - 평일 데이터
        // 평일 - 캠퍼스행 (왕편)
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "1번", departurePoint: "교동", departureTime: "6:01", yeongnamnuTime: "6:14", miryangStationTime: "6:45", campusTime: "6:57", destination: "용성", note: nil),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "2번", departurePoint: "밀양역", departureTime: "-", yeongnamnuTime: nil, miryangStationTime: "7:00", campusTime: "7:12", destination: "칠성", note: nil),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "2번", departurePoint: "교동", departureTime: "6:10", yeongnamnuTime: "6:19", miryangStationTime: "7:20", campusTime: "7:32", destination: "용성", note: nil),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "1번", departurePoint: "터미널", departureTime: "8:05", yeongnamnuTime: "8:10", miryangStationTime: "8:20", campusTime: "8:32", destination: "칠성", note: nil),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "2번", departurePoint: "교동", departureTime: "8:24", yeongnamnuTime: "8:33", miryangStationTime: "8:45", campusTime: "8:53", destination: "부산대", note: "신도로"),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "6번", departurePoint: "유천", departureTime: "8:25", yeongnamnuTime: "8:45", miryangStationTime: "8:56", campusTime: "9:04", destination: "부산대", note: "신도로"),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "1번", departurePoint: "교동", departureTime: "9:12", yeongnamnuTime: "9:25", miryangStationTime: "9:35", campusTime: "9:43", destination: "부산대", note: "신도로"),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "1번", departurePoint: "교동", departureTime: "9:28", yeongnamnuTime: "9:41", miryangStationTime: "9:48", campusTime: "9:56", destination: "부산대", note: "신도로"),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "2번", departurePoint: "교동", departureTime: "9:44", yeongnamnuTime: "9:53", miryangStationTime: "10:05", campusTime: "10:13", destination: "부산대", note: "신도로"),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "1번", departurePoint: "터미널", departureTime: "10:10", yeongnamnuTime: "10:15", miryangStationTime: "10:22", campusTime: "10:32", destination: "용성", note: nil),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "7번", departurePoint: "터미널", departureTime: "11:12", yeongnamnuTime: nil, miryangStationTime: "11:26", campusTime: "11:38", destination: "삼랑진", note: nil),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "1번", departurePoint: "교동", departureTime: "11:20", yeongnamnuTime: "11:33", miryangStationTime: "11:48", campusTime: "11:56", destination: "부산대", note: "신도로"),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "7번", departurePoint: "터미널", departureTime: "12:22", yeongnamnuTime: nil, miryangStationTime: "12:36", campusTime: "12:48", destination: "삼랑진", note: nil),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "2번", departurePoint: "교동", departureTime: "12:32", yeongnamnuTime: "12:41", miryangStationTime: "12:50", campusTime: "13:00", destination: "부산대", note: "신도로"),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "2번", departurePoint: "교동", departureTime: "13:28", yeongnamnuTime: "13:37", miryangStationTime: "13:50", campusTime: "14:02", destination: "부산대", note: "구도로"),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "1번", departurePoint: "교동", departureTime: "13:52", yeongnamnuTime: "14:05", miryangStationTime: "14:14", campusTime: "14:27", destination: "부산대", note: "구도로"),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "7번", departurePoint: "터미널", departureTime: "14:22", yeongnamnuTime: nil, miryangStationTime: "14:36", campusTime: "14:48", destination: "삼랑진", note: nil),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "2번", departurePoint: "교동", departureTime: "14:24", yeongnamnuTime: "14:33", miryangStationTime: "14:45", campusTime: "14:57", destination: "부산대", note: "구도로"),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "2번", departurePoint: "교동", departureTime: "15:20", yeongnamnuTime: "15:29", miryangStationTime: "15:40", campusTime: "15:52", destination: "부산대", note: "구도로"),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "2번", departurePoint: "교동", departureTime: "15:44", yeongnamnuTime: "15:53", miryangStationTime: "16:05", campusTime: "16:17", destination: "부산대", note: "구도로"),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "2번", departurePoint: "교동", departureTime: "16:24", yeongnamnuTime: "16:33", miryangStationTime: "16:42", campusTime: "16:54", destination: "칠성", note: nil),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "1번", departurePoint: "터미널", departureTime: "17:10", yeongnamnuTime: "17:15", miryangStationTime: "17:23", campusTime: "17:35", destination: "용성", note: nil),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "2번", departurePoint: "교동", departureTime: "17:20", yeongnamnuTime: "17:29", miryangStationTime: "17:44", campusTime: "17:56", destination: "부산대", note: "구도로"),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "7번", departurePoint: "터미널", departureTime: "17:25", yeongnamnuTime: "롯데A30", miryangStationTime: "17:45", campusTime: "17:57", destination: "삼랑진", note: nil),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "1번", departurePoint: "교동", departureTime: "17:44", yeongnamnuTime: "17:57", miryangStationTime: "18:10", campusTime: "18:22", destination: "부산대", note: "구도로"),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "6번", departurePoint: "터미널", departureTime: "18:32", yeongnamnuTime: "18:37", miryangStationTime: "18:45", campusTime: "18:57", destination: "용성", note: nil),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "1번", departurePoint: "교동", departureTime: "19:04", yeongnamnuTime: "19:17", miryangStationTime: "19:30", campusTime: "19:42", destination: "부산대", note: "구도로"),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "6번", departurePoint: "터미널", departureTime: "19:30", yeongnamnuTime: "19:35", miryangStationTime: "19:44", campusTime: "19:56", destination: "칠성", note: nil),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "1번", departurePoint: "교동", departureTime: "19:48", yeongnamnuTime: "20:01", miryangStationTime: "20:08", campusTime: "20:20", destination: "부산대", note: "구도로"),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "2번", departurePoint: "교동", departureTime: "20:26", yeongnamnuTime: "20:35", miryangStationTime: "20:42", campusTime: "20:52", destination: "부산대", note: "구도로"),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "1번", departurePoint: "교동", departureTime: "20:40", yeongnamnuTime: "20:53", miryangStationTime: "21:05", campusTime: "21:17", destination: "부산대", note: "구도로"),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "2번", departurePoint: "교동", departureTime: "21:41", yeongnamnuTime: "21:50", miryangStationTime: "21:57", campusTime: "22:09", destination: "부산대", note: "구도로"),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "1번", departurePoint: "교동", departureTime: "22:00", yeongnamnuTime: "22:13", miryangStationTime: "22:22", campusTime: "22:34", destination: "칠성", note: nil),
        BusSchedule(dayType: .weekday, direction: .toCampus, routeNumber: "2번", departurePoint: "교동", departureTime: "22:44", yeongnamnuTime: "22:53", miryangStationTime: "23:00", campusTime: "23:12", destination: "부산대", note: "구도로"),

        // 평일 - 시내행 (복편)
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "7번", departurePoint: "용성", departureTime: "7:00", yeongnamnuTime: "7:25", miryangStationTime: "7:18", campusTime: "7:02", destination: "부북면", note: nil),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "2번", departurePoint: "칠성", departureTime: "7:15", yeongnamnuTime: "7:39", miryangStationTime: "7:32", campusTime: "7:20", destination: "교동", note: nil),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "2번", departurePoint: "용성", departureTime: "7:35", yeongnamnuTime: "8:03", miryangStationTime: "7:56", campusTime: "7:37", destination: "교동", note: nil),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "2번", departurePoint: "칠성", departureTime: "8:36", yeongnamnuTime: "8:59", miryangStationTime: "8:52", campusTime: "8:40", destination: "교동", note: nil),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "1번", departurePoint: "부산대", departureTime: "8:57", yeongnamnuTime: "9:19", miryangStationTime: "9:12", campusTime: "8:57", destination: "교동", note: "구도로"),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "7번", departurePoint: "부산대", departureTime: "9:06", yeongnamnuTime: "9:27", miryangStationTime: "9:20", campusTime: "9:06", destination: "부북면", note: "구도로"),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "1번", departurePoint: "부산대", departureTime: "9:46", yeongnamnuTime: "10:07", miryangStationTime: "10:00", campusTime: "9:46", destination: "교동", note: "구도로"),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "2번", departurePoint: "부산대", departureTime: "9:58", yeongnamnuTime: "10:19", miryangStationTime: "10:12", campusTime: "9:58", destination: "교동", note: "구도로"),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "4-1번", departurePoint: "부산대", departureTime: "10:16", yeongnamnuTime: nil, miryangStationTime: "10:30", campusTime: "10:16", destination: "현대A", note: "구도로"),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "2번", departurePoint: "용성", departureTime: "10:35", yeongnamnuTime: "10:59", miryangStationTime: "10:52", campusTime: "10:38", destination: "교동", note: nil),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "1-2번", departurePoint: "삼랑진", departureTime: "11:58", yeongnamnuTime: "12:39", miryangStationTime: "12:32", campusTime: "12:18", destination: "현대A", note: nil),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "7-1번", departurePoint: "부산대", departureTime: "12:00", yeongnamnuTime: "12:23", miryangStationTime: "12:16", campusTime: "12:00", destination: "부북면", note: "구도로"),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "1번", departurePoint: "삼랑진", departureTime: "13:08", yeongnamnuTime: "13:51", miryangStationTime: "13:44", campusTime: "13:28", destination: "교동", note: nil),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "2번", departurePoint: "부산대", departureTime: "13:00", yeongnamnuTime: "13:23", miryangStationTime: "13:16", campusTime: "13:00", destination: "교동", note: "구도로"),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "1번", departurePoint: "부산대", departureTime: "14:05", yeongnamnuTime: "14:23", miryangStationTime: "14:16", campusTime: "14:05", destination: "교동", note: "신도로"),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "7번", departurePoint: "부산대", departureTime: "14:27", yeongnamnuTime: "14:47", miryangStationTime: "14:40", campusTime: "14:27", destination: "현대A", note: "신도로"),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "1번", departurePoint: "삼랑진", departureTime: "15:08", yeongnamnuTime: "15:51", miryangStationTime: "15:44", campusTime: "15:28", destination: "교동", note: nil),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "2번", departurePoint: "부산대", departureTime: "15:00", yeongnamnuTime: "15:23", miryangStationTime: "15:16", campusTime: "15:00", destination: "교동", note: "신도로"),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "1번", departurePoint: "부산대", departureTime: "15:52", yeongnamnuTime: "16:07", miryangStationTime: "16:00", campusTime: "15:52", destination: "교동", note: "신도로"),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "4-1번", departurePoint: "부산대", departureTime: "16:19", yeongnamnuTime: nil, miryangStationTime: "16:28", campusTime: "16:19", destination: "현대A", note: "신도로"),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "2번", departurePoint: "칠성", departureTime: "16:58", yeongnamnuTime: "17:23", miryangStationTime: "17:16", campusTime: "17:02", destination: "교동", note: nil),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "2번", departurePoint: "용성", departureTime: "17:40", yeongnamnuTime: "18:03", miryangStationTime: "17:56", campusTime: "17:42", destination: "교동", note: nil),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "7번", departurePoint: "부산대", departureTime: "17:58", yeongnamnuTime: "18:15", miryangStationTime: "18:08", campusTime: "17:58", destination: "부북면", note: "신도로"),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "2번", departurePoint: "삼랑진", departureTime: "18:20", yeongnamnuTime: "19:07", miryangStationTime: "19:00", campusTime: "18:42", destination: "교동", note: nil),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "7-1번", departurePoint: "부산대", departureTime: "18:22", yeongnamnuTime: "18:39", miryangStationTime: "18:32", campusTime: "18:22", destination: "부북면", note: "신도로"),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "7-1번", departurePoint: "용성", departureTime: "19:03", yeongnamnuTime: "19:31", miryangStationTime: "19:24", campusTime: "19:08", destination: "부북면", note: nil),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "1번", departurePoint: "부산대", departureTime: "19:42", yeongnamnuTime: "19:57", miryangStationTime: "19:50", campusTime: "19:42", destination: "교동", note: "신도로"),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "2번", departurePoint: "칠성", departureTime: "20:00", yeongnamnuTime: "20:25", miryangStationTime: "20:18", campusTime: "20:04", destination: "교동", note: nil),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "7번", departurePoint: "부산대", departureTime: "20:20", yeongnamnuTime: "20:37", miryangStationTime: "20:30", campusTime: "20:20", destination: "부북면", note: "신도로"),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "7번", departurePoint: "부산대", departureTime: "20:52", yeongnamnuTime: "21:14", miryangStationTime: "21:07", campusTime: "20:52", destination: "부북면", note: "신도로"),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "4-1번", departurePoint: "부산대", departureTime: "21:18", yeongnamnuTime: nil, miryangStationTime: "21:28", campusTime: "21:18", destination: "현대A", note: "신도로"),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "2번", departurePoint: "부산대", departureTime: "22:12", yeongnamnuTime: "22:31", miryangStationTime: "22:24", campusTime: "22:12", destination: "교동", note: "신도로"),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "2번", departurePoint: "칠성", departureTime: "22:40", yeongnamnuTime: "23:07", miryangStationTime: "23:00", campusTime: "22:44", destination: "교동", note: nil),
        BusSchedule(dayType: .weekday, direction: .fromCampus, routeNumber: "2번", departurePoint: "부산대", departureTime: "23:12", yeongnamnuTime: "23:27", miryangStationTime: "23:20", campusTime: "23:12", destination: "교동", note: "신도로"),
        
        // MARK: - 주말·공휴일 데이터
        // 주말 - 캠퍼스행 (왕편)
        BusSchedule(dayType: .weekend, direction: .toCampus, routeNumber: "역", departurePoint: "밀양역", departureTime: "7:00", yeongnamnuTime: nil, miryangStationTime: "7:00", campusTime: "7:12", destination: "칠성", note: nil),
        BusSchedule(dayType: .weekend, direction: .toCampus, routeNumber: "1번", departurePoint: "터미널", departureTime: "8:05", yeongnamnuTime: "8:10", miryangStationTime: "8:20", campusTime: "8:32", destination: "칠성", note: nil),
        BusSchedule(dayType: .weekend, direction: .toCampus, routeNumber: "2번", departurePoint: "교동", departureTime: "8:25", yeongnamnuTime: "8:34", miryangStationTime: "8:45", campusTime: "8:53", destination: "부산대", note: "신도로"),
        BusSchedule(dayType: .weekend, direction: .toCampus, routeNumber: "1번", departurePoint: "터미널", departureTime: "10:10", yeongnamnuTime: "10:15", miryangStationTime: "10:22", campusTime: "10:32", destination: "용성", note: nil),
        BusSchedule(dayType: .weekend, direction: .toCampus, routeNumber: "7번", departurePoint: "터미널", departureTime: "11:12", yeongnamnuTime: nil, miryangStationTime: "11:26", campusTime: "11:38", destination: "삼랑진", note: nil),
        BusSchedule(dayType: .weekend, direction: .toCampus, routeNumber: "7번", departurePoint: "터미널", departureTime: "12:22", yeongnamnuTime: nil, miryangStationTime: "12:36", campusTime: "12:48", destination: "삼랑진", note: nil),
        BusSchedule(dayType: .weekend, direction: .toCampus, routeNumber: "7번", departurePoint: "터미널", departureTime: "14:22", yeongnamnuTime: nil, miryangStationTime: "14:36", campusTime: "14:48", destination: "삼랑진", note: nil),
        BusSchedule(dayType: .weekend, direction: .toCampus, routeNumber: "2번", departurePoint: "교동", departureTime: "15:15", yeongnamnuTime: "15:24", miryangStationTime: "15:32", campusTime: "15:44", destination: "부산대", note: "구도로"),
        BusSchedule(dayType: .weekend, direction: .toCampus, routeNumber: "2번", departurePoint: "터미널", departureTime: "16:25", yeongnamnuTime: "16:34", miryangStationTime: "16:42", campusTime: "16:54", destination: "칠성", note: nil),
        BusSchedule(dayType: .weekend, direction: .toCampus, routeNumber: "1번", departurePoint: "터미널", departureTime: "17:10", yeongnamnuTime: "17:15", miryangStationTime: "17:23", campusTime: "17:35", destination: "용성", note: nil),
        BusSchedule(dayType: .weekend, direction: .toCampus, routeNumber: "7번", departurePoint: "터미널", departureTime: "17:25", yeongnamnuTime: "롯데A30", miryangStationTime: "17:45", campusTime: "17:57", destination: "삼랑진", note: nil),
        BusSchedule(dayType: .weekend, direction: .toCampus, routeNumber: "1번", departurePoint: "교동", departureTime: "17:36", yeongnamnuTime: "17:49", miryangStationTime: "18:10", campusTime: "18:22", destination: "부산대", note: "구도로"),
        BusSchedule(dayType: .weekend, direction: .toCampus, routeNumber: "1번", departurePoint: "터미널", departureTime: "18:29", yeongnamnuTime: "18:34", miryangStationTime: "18:45", campusTime: "18:57", destination: "용성", note: nil),
        BusSchedule(dayType: .weekend, direction: .toCampus, routeNumber: "6번", departurePoint: "터미널", departureTime: "19:30", yeongnamnuTime: "19:35", miryangStationTime: "19:44", campusTime: "19:56", destination: "칠성", note: nil),
        BusSchedule(dayType: .weekend, direction: .toCampus, routeNumber: "2번", departurePoint: "교동", departureTime: "20:02", yeongnamnuTime: "20:11", miryangStationTime: "20:24", campusTime: "20:36", destination: "부산대", note: "구도로"),
        BusSchedule(dayType: .weekend, direction: .toCampus, routeNumber: "1번", departurePoint: "교동", departureTime: "20:46", yeongnamnuTime: "20:59", miryangStationTime: "21:20", campusTime: "21:32", destination: "부산대", note: "구도로"),
        BusSchedule(dayType: .weekend, direction: .toCampus, routeNumber: "2번", departurePoint: "교동", departureTime: "21:55", yeongnamnuTime: "22:04", miryangStationTime: "22:18", campusTime: "22:30", destination: "칠성", note: nil),
        
        // 주말 - 시내행 (복편)
        BusSchedule(dayType: .weekend, direction: .fromCampus, routeNumber: "2번", departurePoint: "칠성", departureTime: "7:15", yeongnamnuTime: "7:42", miryangStationTime: "7:35", campusTime: "7:20", destination: "교동", note: nil),
        BusSchedule(dayType: .weekend, direction: .fromCampus, routeNumber: "1번", departurePoint: "칠성", departureTime: "8:36", yeongnamnuTime: "9:12", miryangStationTime: "9:05", campusTime: "8:40", destination: "교동", note: nil),
        BusSchedule(dayType: .weekend, direction: .fromCampus, routeNumber: "1번", departurePoint: "부산대", departureTime: "8:57", yeongnamnuTime: "9:17", miryangStationTime: "9:10", campusTime: "8:57", destination: "교동", note: "구도로"),
        BusSchedule(dayType: .weekend, direction: .fromCampus, routeNumber: "2번", departurePoint: "용성", departureTime: "10:35", yeongnamnuTime: "11:02", miryangStationTime: "10:55", campusTime: "10:38", destination: "교동", note: nil),
        BusSchedule(dayType: .weekend, direction: .fromCampus, routeNumber: "1번", departurePoint: "삼랑진", departureTime: "11:58", yeongnamnuTime: "12:47", miryangStationTime: "12:40", campusTime: "12:18", destination: "교동", note: nil),
        BusSchedule(dayType: .weekend, direction: .fromCampus, routeNumber: "2번", departurePoint: "삼랑진", departureTime: "13:08", yeongnamnuTime: "13:52", miryangStationTime: "13:45", campusTime: "13:28", destination: "교동", note: nil),
        BusSchedule(dayType: .weekend, direction: .fromCampus, routeNumber: "2번", departurePoint: "삼랑진", departureTime: "15:08", yeongnamnuTime: "15:52", miryangStationTime: "15:45", campusTime: "15:28", destination: "교동", note: nil),
        BusSchedule(dayType: .weekend, direction: .fromCampus, routeNumber: "1번", departurePoint: "부산대", departureTime: "15:50", yeongnamnuTime: "16:17", miryangStationTime: "16:10", campusTime: "15:50", destination: "교동", note: "신도로"),
        BusSchedule(dayType: .weekend, direction: .fromCampus, routeNumber: "2번", departurePoint: "칠성", departureTime: "16:58", yeongnamnuTime: "17:22", miryangStationTime: "17:15", campusTime: "17:02", destination: "교동", note: nil),
        BusSchedule(dayType: .weekend, direction: .fromCampus, routeNumber: "1번", departurePoint: "용성", departureTime: "17:40", yeongnamnuTime: "18:02", miryangStationTime: "17:55", campusTime: "17:42", destination: "교동", note: nil),
        BusSchedule(dayType: .weekend, direction: .fromCampus, routeNumber: "2번", departurePoint: "삼랑진", departureTime: "18:20", yeongnamnuTime: "19:02", miryangStationTime: "18:55", campusTime: "18:42", destination: "교동", note: nil),
        BusSchedule(dayType: .weekend, direction: .fromCampus, routeNumber: "1-2번", departurePoint: "부산대", departureTime: "18:22", yeongnamnuTime: "18:37", miryangStationTime: "18:30", campusTime: "18:22", destination: "현대A", note: "신도로"),
        BusSchedule(dayType: .weekend, direction: .fromCampus, routeNumber: "7-1번", departurePoint: "용성", departureTime: "19:03", yeongnamnuTime: "19:31", miryangStationTime: "19:24", campusTime: "19:08", destination: "부북면", note: nil),
        BusSchedule(dayType: .weekend, direction: .fromCampus, routeNumber: "1번", departurePoint: "칠성", departureTime: "20:00", yeongnamnuTime: "20:25", miryangStationTime: "20:18", campusTime: "20:04", destination: "교동", note: nil),
        BusSchedule(dayType: .weekend, direction: .fromCampus, routeNumber: "1번", departurePoint: "부산대", departureTime: "20:36", yeongnamnuTime: "21:01", miryangStationTime: "20:54", campusTime: "20:36", destination: "교동", note: "신도로"),
        BusSchedule(dayType: .weekend, direction: .fromCampus, routeNumber: "1번", departurePoint: "부산대", departureTime: "21:34", yeongnamnuTime: "21:51", miryangStationTime: "21:44", campusTime: "21:34", destination: "교동", note: "신도로"),
        BusSchedule(dayType: .weekend, direction: .fromCampus, routeNumber: "1번", departurePoint: "칠성", departureTime: "22:34", yeongnamnuTime: "22:57", miryangStationTime: "22:50", campusTime: "22:38", destination: "교동", note: nil),
        
        // MARK: - 방학 기간 데이터
        // 방학 - 캠퍼스행 (왕편)
        BusSchedule(dayType: .vacation, direction: .toCampus, routeNumber: "1번", departurePoint: "교동", departureTime: "6:01", yeongnamnuTime: "6:14", miryangStationTime: "6:45", campusTime: "6:57", destination: "용성", note: nil),
        BusSchedule(dayType: .vacation, direction: .toCampus, routeNumber: "2번", departurePoint: "밀양역", departureTime: "7:00", yeongnamnuTime: nil, miryangStationTime: "7:00", campusTime: "7:12", destination: "칠성", note: nil),
        BusSchedule(dayType: .vacation, direction: .toCampus, routeNumber: "2번", departurePoint: "교동", departureTime: "6:10", yeongnamnuTime: "6:19", miryangStationTime: "7:20", campusTime: "7:32", destination: "용성", note: nil),
        BusSchedule(dayType: .vacation, direction: .toCampus, routeNumber: "1번", departurePoint: "터미널", departureTime: "8:05", yeongnamnuTime: "8:10", miryangStationTime: "8:20", campusTime: "8:32", destination: "칠성", note: nil),
        BusSchedule(dayType: .vacation, direction: .toCampus, routeNumber: "2번", departurePoint: "교동", departureTime: "8:24", yeongnamnuTime: "8:33", miryangStationTime: "8:45", campusTime: "8:53", destination: "부산대", note: "신도로"),
        BusSchedule(dayType: .vacation, direction: .toCampus, routeNumber: "1번", departurePoint: "교동", departureTime: "9:12", yeongnamnuTime: "9:25", miryangStationTime: "9:35", campusTime: "9:43", destination: "부산대", note: "신도로"),
        BusSchedule(dayType: .vacation, direction: .toCampus, routeNumber: "1번", departurePoint: "터미널", departureTime: "10:10", yeongnamnuTime: "10:15", miryangStationTime: "10:22", campusTime: "10:32", destination: "용성", note: nil),
        BusSchedule(dayType: .vacation, direction: .toCampus, routeNumber: "7번", departurePoint: "터미널", departureTime: "11:12", yeongnamnuTime: nil, miryangStationTime: "11:26", campusTime: "11:38", destination: "삼랑진", note: nil),
        BusSchedule(dayType: .vacation, direction: .toCampus, routeNumber: "7번", departurePoint: "터미널", departureTime: "12:22", yeongnamnuTime: nil, miryangStationTime: "12:36", campusTime: "12:48", destination: "삼랑진", note: nil),
        BusSchedule(dayType: .vacation, direction: .toCampus, routeNumber: "2번", departurePoint: "교동", departureTime: "13:28", yeongnamnuTime: "13:37", miryangStationTime: "13:50", campusTime: "14:02", destination: "부산대", note: "구도로"),
        BusSchedule(dayType: .vacation, direction: .toCampus, routeNumber: "7번", departurePoint: "터미널", departureTime: "14:22", yeongnamnuTime: nil, miryangStationTime: "14:36", campusTime: "14:48", destination: "삼랑진", note: nil),
        BusSchedule(dayType: .vacation, direction: .toCampus, routeNumber: "2번", departurePoint: "교동", departureTime: "15:20", yeongnamnuTime: "15:29", miryangStationTime: "15:40", campusTime: "15:52", destination: "부산대", note: "구도로"),
        BusSchedule(dayType: .vacation, direction: .toCampus, routeNumber: "2번", departurePoint: "교동", departureTime: "16:24", yeongnamnuTime: "16:33", miryangStationTime: "16:42", campusTime: "16:54", destination: "칠성", note: nil),
        BusSchedule(dayType: .vacation, direction: .toCampus, routeNumber: "1번", departurePoint: "터미널", departureTime: "17:10", yeongnamnuTime: "17:15", miryangStationTime: "17:23", campusTime: "17:35", destination: "용성", note: nil),
        BusSchedule(dayType: .vacation, direction: .toCampus, routeNumber: "7번", departurePoint: "터미널", departureTime: "17:25", yeongnamnuTime: "롯데A30", miryangStationTime: "17:45", campusTime: "17:57", destination: "삼랑진", note: nil),
        BusSchedule(dayType: .vacation, direction: .toCampus, routeNumber: "1번", departurePoint: "교동", departureTime: "17:44", yeongnamnuTime: "17:57", miryangStationTime: "18:10", campusTime: "18:22", destination: "부산대", note: "구도로"),
        BusSchedule(dayType: .vacation, direction: .toCampus, routeNumber: "6번", departurePoint: "터미널", departureTime: "18:32", yeongnamnuTime: "18:37", miryangStationTime: "18:45", campusTime: "18:57", destination: "용성", note: nil),
        BusSchedule(dayType: .vacation, direction: .toCampus, routeNumber: "6번", departurePoint: "터미널", departureTime: "19:30", yeongnamnuTime: "19:35", miryangStationTime: "19:44", campusTime: "19:56", destination: "칠성", note: nil),
        BusSchedule(dayType: .vacation, direction: .toCampus, routeNumber: "1번", departurePoint: "교동", departureTime: "22:00", yeongnamnuTime: "22:13", miryangStationTime: "22:22", campusTime: "22:34", destination: "칠성", note: nil),
        
        // 방학 - 시내행 (복편)
        BusSchedule(dayType: .vacation, direction: .fromCampus, routeNumber: "7번", departurePoint: "용성", departureTime: "7:00", yeongnamnuTime: "7:25", miryangStationTime: "7:18", campusTime: "7:02", destination: "부북면", note: nil),
        BusSchedule(dayType: .vacation, direction: .fromCampus, routeNumber: "2번", departurePoint: "칠성", departureTime: "7:15", yeongnamnuTime: "7:39", miryangStationTime: "7:32", campusTime: "7:20", destination: "교동", note: nil),
        BusSchedule(dayType: .vacation, direction: .fromCampus, routeNumber: "2번", departurePoint: "용성", departureTime: "7:35", yeongnamnuTime: "8:03", miryangStationTime: "7:56", campusTime: "7:37", destination: "교동", note: nil),
        BusSchedule(dayType: .vacation, direction: .fromCampus, routeNumber: "2번", departurePoint: "칠성", departureTime: "8:36", yeongnamnuTime: "8:59", miryangStationTime: "8:52", campusTime: "8:40", destination: "교동", note: nil),
        BusSchedule(dayType: .vacation, direction: .fromCampus, routeNumber: "1번", departurePoint: "부산대", departureTime: "8:57", yeongnamnuTime: "9:19", miryangStationTime: "9:12", campusTime: "8:57", destination: "교동", note: "구도로"),
        BusSchedule(dayType: .vacation, direction: .fromCampus, routeNumber: "1번", departurePoint: "부산대", departureTime: "9:46", yeongnamnuTime: "10:07", miryangStationTime: "10:00", campusTime: "9:46", destination: "교동", note: "구도로"),
        BusSchedule(dayType: .vacation, direction: .fromCampus, routeNumber: "2번", departurePoint: "용성", departureTime: "10:35", yeongnamnuTime: "10:59", miryangStationTime: "10:52", campusTime: "10:38", destination: "교동", note: nil),
        BusSchedule(dayType: .vacation, direction: .fromCampus, routeNumber: "1-2번", departurePoint: "삼랑진", departureTime: "11:58", yeongnamnuTime: "12:39", miryangStationTime: "12:32", campusTime: "12:18", destination: "현대A", note: nil),
        BusSchedule(dayType: .vacation, direction: .fromCampus, routeNumber: "1번", departurePoint: "삼랑진", departureTime: "13:08", yeongnamnuTime: "13:51", miryangStationTime: "13:44", campusTime: "13:28", destination: "교동", note: nil),
        BusSchedule(dayType: .vacation, direction: .fromCampus, routeNumber: "1번", departurePoint: "부산대", departureTime: "14:05", yeongnamnuTime: "14:23", miryangStationTime: "14:16", campusTime: "14:05", destination: "교동", note: "신도로"),
        BusSchedule(dayType: .vacation, direction: .fromCampus, routeNumber: "1번", departurePoint: "삼랑진", departureTime: "15:08", yeongnamnuTime: "15:51", miryangStationTime: "15:44", campusTime: "15:28", destination: "교동", note: nil),
        BusSchedule(dayType: .vacation, direction: .fromCampus, routeNumber: "1번", departurePoint: "부산대", departureTime: "15:52", yeongnamnuTime: "16:07", miryangStationTime: "16:00", campusTime: "15:52", destination: "교동", note: "신도로"),
        BusSchedule(dayType: .vacation, direction: .fromCampus, routeNumber: "2번", departurePoint: "칠성", departureTime: "16:58", yeongnamnuTime: "17:23", miryangStationTime: "17:16", campusTime: "17:02", destination: "교동", note: nil),
        BusSchedule(dayType: .vacation, direction: .fromCampus, routeNumber: "2번", departurePoint: "용성", departureTime: "17:40", yeongnamnuTime: "18:03", miryangStationTime: "17:56", campusTime: "17:42", destination: "교동", note: nil),
        BusSchedule(dayType: .vacation, direction: .fromCampus, routeNumber: "2번", departurePoint: "삼랑진", departureTime: "18:20", yeongnamnuTime: "19:07", miryangStationTime: "19:00", campusTime: "18:42", destination: "교동", note: nil),
        BusSchedule(dayType: .vacation, direction: .fromCampus, routeNumber: "7-1번", departurePoint: "부산대", departureTime: "18:22", yeongnamnuTime: "18:39", miryangStationTime: "18:32", campusTime: "18:22", destination: "부북면", note: "신도로"),
        BusSchedule(dayType: .vacation, direction: .fromCampus, routeNumber: "7-1번", departurePoint: "용성", departureTime: "19:03", yeongnamnuTime: "19:31", miryangStationTime: "19:24", campusTime: "19:08", destination: "부북면", note: nil),
        BusSchedule(dayType: .vacation, direction: .fromCampus, routeNumber: "2번", departurePoint: "칠성", departureTime: "20:00", yeongnamnuTime: "20:25", miryangStationTime: "20:18", campusTime: "20:04", destination: "교동", note: nil),
        BusSchedule(dayType: .vacation, direction: .fromCampus, routeNumber: "2번", departurePoint: "칠성", departureTime: "22:40", yeongnamnuTime: "23:07", miryangStationTime: "23:00", campusTime: "22:44", destination: "교동", note: nil)
    ]
}
