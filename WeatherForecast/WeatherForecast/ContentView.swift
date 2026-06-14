//
//  ContentView.swift
//  WeatherForecast
//
//  Created by Sanithu on 2026-06-09.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            ScrollView(.horizontal) {
                HStack {
                    DayForecast(day: "Mon", isRainy: false, high: 70, low: 50)
                    DayForecast(day: "Tue", isRainy: true, high: 60, low: 40)
                    DayForecast(day: "Wed", isRainy: true, high: 90, low: 40)
                    DayForecast(day: "Thu", isRainy: false, high: 60, low: 40)
                    DayForecast(day: "Fri", isRainy: false, high: 60, low: 40)
                    DayForecast(day: "Sat", isRainy: false, high: 60, low: 40)
                    DayForecast(day: "Sun", isRainy: false, high: 60, low: 40)
                }
                .padding()
            }
            WeekForecast()
        }
    }
}

struct DayForecast: View {
    let day: String
    let isRainy: Bool
    let high: Int
    let low: Int
    
    var iconName: String {
        if isRainy {
            return "cloud.rain.fill"
        } else {
            return "sun.max.fill"
        }
    }
    
    var iconColor: Color {
        if isRainy {
            return Color.blue
        } else {
            return Color.yellow
        }
    }
    
    var highColor: Color {
        if (high > 80) {
            return Color.red
        } else {
            return Color.black
        }
    }
    
    var body: some View {
        VStack(spacing: 8) {
            Text(day)
                .font(Font.headline)
            Image(systemName: iconName)
                .foregroundStyle(iconColor)
                .font(Font.largeTitle)
                .padding(5)
            Text(("High: \(high)º"))
                .fontWeight(Font.Weight.semibold)
                .foregroundStyle(highColor)
            Text(("Low: \(low)º"))
                .fontWeight(Font.Weight.medium)
                .foregroundStyle(Color.secondary)

        }
        .padding()
        .border(Color.black, width: 2)
    }
}

struct WeekForecast: View {
    var body: some View {
        VStack(spacing: 8) {
            Text("Week Forecast")
                .font(Font.headline)
                .foregroundStyle(Color.red)
            Text("Average Low: 20º")
            Text("Average High: 40º")
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
