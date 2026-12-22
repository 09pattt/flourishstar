//
//  HomeView.swift
//  Flourish
//
//  Created by พัดพัด on 20/12/26.
//

import SwiftUI

struct HomeView: View {
    
    private enum Config {
        enum Size {
            static let title: CGFloat = 40
            static let subtitle: CGFloat = 14
            static let menu: CGFloat = 48
            static let menuIcon: CGFloat = 24
        }
    }
    
    // MARK: - Body

    var body: some View {
        ScrollView {
            
        }
        .safeAreaBar(edge: .top) {
            HStack(alignment: .top) {
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("Overview")
                        .font(.system(size: Config.Size.title, weight: .bold, design: .default))
                        .foregroundStyle(.primary)
                    
                    HStack(alignment: .center, spacing: 4) {
                        Image(systemName: "star.calendar")
                            .font(.system(size: Config.Size.subtitle, weight: .semibold))
                            .foregroundStyle(.secondary)
                        
                        Text("5 missions on going today")
                            .font(.system(size: Config.Size.subtitle, weight: .medium))
                            .foregroundStyle(.secondary)
                    }
                }
                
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
                        .font(.system(size: Config.Size.menuIcon, weight: .semibold))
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

#Preview {
    HomeView()
}
