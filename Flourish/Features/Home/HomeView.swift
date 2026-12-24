//
//  HomeView.swift
//  Flourish
//
//  Created by พัดพัด on 20/12/26.
//
//

import SwiftUI

// MARK: - Body

struct HomeView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Overview")
                        .font(.system(size: 32, weight: .bold, design: .default))
                        .foregroundStyle(.primary)
                }
                
                // Home content stack
                
                TourView()
                TodayView()
                InThisWeekView()
                ReorderButton()
                
            }
            .padding(.horizontal)
        }
        
        // Safe area bar
        
        .safeAreaBar(edge: .top) {
            HStack(alignment: .center) {
                HStack(spacing: 6) {
                    Image(systemName: "star")
                    
                    Text("537")
                }
                .font(.system(size: 18, weight: .semibold))
                .fontDesign(.rounded)
                .frame(width: nil, height: 48)
                .padding(.horizontal, 16)
                .glassEffect(.regular.interactive(), in: .capsule)
                
                Spacer()
                
                HomeMenu()
            }
            .padding(.horizontal, 20)
            .padding(.top, 12)
            .padding(.bottom, 16)
        }
        .scrollEdgeEffectStyle(.soft, for: .top)
    }
}

// MARK: - Today view

private struct TodayView: View {
    @State private var isExpanded: Bool = true
    
    var body: some View {
        DisclosureGroup(isExpanded: $isExpanded) {
            HStack(spacing: 12) {
                Card(
                    icon: "star.calendar",
                    title: "5",
                    text: "Remaining",
                    color: Color.pink
                )
                
                Card(
                    icon: "checkmark",
                    title: "39",
                    text: "Done",
                    color: Color.blue
                )
            }
            .padding(.vertical)
        } label: {
            Label("Today", systemImage: "calendar.day")
                .font(.headline.bold())
        }
        .tint(.primary)
    }
    
    // MARK: Card
    
    private struct Card: View {
        let icon: String
        let title: String
        let text: String
        let color: Color
        
        var body: some View {
            VStack(alignment: .leading, spacing: 12) {
                
                HStack {
                    Image(systemName: icon)
                        .font(.title)
                    
                    Spacer()
                    
                    Text(title)
                        .font(.title.bold())
                }
                
                VStack(alignment: .trailing) {
                    Text(text)
                        .font(.subheadline.weight(.medium))
                }
            }
            .fontDesign(.rounded)
            .foregroundStyle(color)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(color.opacity(0.15))
            .clipShape(
                RoundedRectangle(cornerRadius: 24)
            )
        }
    }
}

// MARK: - In this week view

private struct InThisWeekView: View {
    @State private var isExpanded: Bool = true
    private let blockHeight: CGFloat = 160
    private let fillOpacity: Double = 0.15
    
    var body: some View {
        DisclosureGroup(isExpanded: $isExpanded) {
            VStack {
                GeometryReader { geometry in
                    ScrollView(.horizontal) {
                        LazyHStack(spacing: 0) {
                            RoundedRectangle(cornerRadius: 24)
                                .fill(.red.opacity(fillOpacity))
                                .frame(
                                    width: geometry.size.width,
                                    height: blockHeight
                                )
                            
                            RoundedRectangle(cornerRadius: 24)
                                .fill(.yellow.opacity(fillOpacity))
                                .frame(
                                    width: geometry.size.width,
                                    height: blockHeight
                                )
                            
                            RoundedRectangle(cornerRadius: 24)
                                .fill(.pink.opacity(fillOpacity))
                                .frame(
                                    width: geometry.size.width,
                                    height: blockHeight
                                )
                        }
                        .scrollTargetLayout()
                    }
                    .scrollTargetBehavior(.paging)
                    .scrollIndicators(.hidden)
                }
                .frame(height: blockHeight)
            }
            .padding(.vertical)
        } label: {
            Label("In this week", systemImage: "calendar.day.timeline.left")
                .font(.headline.bold())
        }
        .tint(.primary)
    }
}

// MARK: - Tour view

private struct TourView: View {
    @State private var isExpanded: Bool = true
    
    var body: some View {
        DisclosureGroup(isExpanded: $isExpanded) {
            VStack(spacing: 12) {
                Image(systemName: "bus.fill")
                Text("TourView")
            }
            .padding(.vertical)
        } label: {
            Label("Take a tour", systemImage: "bus.fill")
                .font(.headline.bold())
        }
        .tint(.primary)
    }
}

// MARK: - Reorder button

private struct ReorderButton: View {
    var body: some View {
        Button {
            print("Reorder")
        } label: {
            Text("Reorder")
                .font(.headline.bold())
                .foregroundStyle(Color.accentColor)
                .frame(maxWidth: .infinity)
                .frame(height: 48)
                .background(Color.accentColor.opacity(0.15))
                .clipShape(Capsule())
        }
    }
}

// MARK: - Safe area components

private struct HomeMenu: View {
    var body: some View {
        Menu {
            Button {
                print("Edit view")
            } label: {
                Label("Edit view", systemImage: "text.line.first.and.arrowtriangle.forward")
            }
            
            Button {
                print("Expand view")
            } label: {
                Label("Expand view", systemImage: "arrow.up.and.line.horizontal.and.arrow.down")
            }
            
            Button {
                print("Collapse view")
            } label: {
                Label("Collapse view", systemImage: "arrow.down.and.line.horizontal.and.arrow.up")
            }
        } label: {
            Image(systemName: "slider.horizontal.3")
                .font(.system(size: 24, weight: .semibold))
                .foregroundStyle(.primary)
                .frame(width: 48, height: 48)
                .contentShape(Circle())
        }
        .buttonStyle(.plain)
        .glassEffect(.regular.interactive(), in: .circle)
    }
}
