//
//  CalenderView.swift
//  NamNam
//
//  Created by Noha Ali Gomaa on 19/02/2026.
//

import SwiftUI

struct ScheduleView: View {
    @EnvironmentObject var savedViewModel: SavedMealViewModel

    var body: some View {
        NavigationStack {
            Group {
                if savedViewModel.scheduled.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: "calendar.badge.exclamationmark")
                            .font(.system(size: 60))
                            .foregroundColor(.gray.opacity(0.5))
                        Text("No Meals Scheduled")
                            .font(.title2)
                            .fontWeight(.semibold)
                        Text("Tap the 📅 on any meal to schedule it")
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)

                } else {
                    ScrollView {
                        LazyVStack(spacing: 16) {
                            ForEach(savedViewModel.scheduled, id: \.objectID) { saved in
                                VStack(alignment: .leading, spacing: 6) {

                                    // Date label above card
                                    if let date = saved.scheduledDate {
                                        HStack {
                                            Image(systemName: "calendar")
                                                .foregroundColor(.green)
                                            Text(date.formatted(date: .long, time: .omitted))
                                                .font(.subheadline)
                                                .fontWeight(.semibold)
                                                .foregroundColor(.green)
                                        }
                                        .padding(.horizontal, 32)
                                    }

                                    MealsCard(meal: Meal(
                                        idMeal: saved.id ?? "",
                                        strMeal: saved.name ?? "",
                                        strCategory: saved.category,
                                        strArea: saved.area,
                                        strMealThumb: saved.thumbnail
                                    ))
                                }
                            }
                        }
                        .padding(.vertical)
                    }
                }
            }
            .navigationTitle("Schedule 📅")
            .onAppear {
                savedViewModel.fetchScheduled()
            }
        }
    }
}

#Preview {
    ScheduleView()
        .environmentObject(SavedMealViewModel())
}
