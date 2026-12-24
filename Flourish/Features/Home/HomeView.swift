//
//  HomeView.swift
//  Flourish
//
//  Created by พัดพัด on 20/12/26.
//
//

import SwiftUI

struct HomeView: View {
    
    private enum Config {
        enum Size {
            static let menu: CGFloat = 48
            static let menuFont: CGFloat = 24
        }
    }
    
    // MARK: - Body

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
                ReorderButton()
                
            }
            .padding(.horizontal)
        }
        
        // MARK: - Safe area bar
        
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
                
                Menu {
                    Label("View menu", systemImage: "text.rectangle.page")
                    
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
                    
                    Divider()
                    
                    Label("Development", systemImage: "wrench.and.screwdriver")
                    
                    Button {
                        print("Define")
                    } label: {
                        Label("Define", systemImage: "gear")
                    }
                    Button {
                        print("Information")
                    } label: {
                        Label("Information", systemImage: "text.menu")
                    }
                } label: {
                    Image(systemName: "slider.horizontal.3")
                        .font(.system(size: Config.Size.menuFont, weight: .semibold))
                        .foregroundStyle(.primary)
                        .frame(width: Config.Size.menu, height: Config.Size.menu)
                        .contentShape(Circle())
                }
                .buttonStyle(.plain)
                .glassEffect(.regular.interactive(), in: .circle)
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
