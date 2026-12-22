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
                
                // MARK: - Today view
                
                Text("Today")
                    .font(.title.bold())
                
                HStack(spacing: 12) {
                    
                    // Remaining
                    VStack(alignment: .leading, spacing: 12) {
                        
                        HStack {
                            Image(systemName: "star.calendar")
                                .font(.title)
                            
                            Spacer()
                            
                            Text("12")
                                .font(.title.bold())
                        }
                        
                        VStack(alignment: .trailing) {
                            Text("Remaining")
                                .font(.subheadline.weight(.medium))
                        }
                    }
                    .foregroundStyle(Color.blue)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color.blue.opacity(0.12))
                    .clipShape(
                        RoundedRectangle(cornerRadius: 24)
                    )
                    
                    // Done
                    VStack(alignment: .leading, spacing: 12) {
                        
                        HStack {
                            Image(systemName: "checkmark")
                                .font(.title)
                            
                            Spacer()
                            
                            Text("8")
                                .font(.title.bold())
                        }
                        
                        VStack(alignment: .trailing) {
                            Text("Done")
                                .font(.subheadline.weight(.medium))
                        }
                    }
                    .fontDesign(.rounded)
                    .foregroundStyle(Color.green)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color.green.opacity(0.12))
                    .clipShape(
                        RoundedRectangle(cornerRadius: 24)
                    )
                }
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

#Preview {
    HomeView()
}
