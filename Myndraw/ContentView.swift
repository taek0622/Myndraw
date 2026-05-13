//
//  ContentView.swift
//  Myndraw
//
//  Created by 김민택 on 4/20/25.
//

import SwiftUI

class MapInfo: Hashable, Identifiable, ObservableObject {
    let id = UUID()
    var title: String
    let createDate = Date.now
    @Published var rootNode: Node

    init(title: String, rootNode: Node) {
        self.title = title
        self.rootNode = rootNode
    }

    static func == (lhs: MapInfo, rhs: MapInfo) -> Bool {
        lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

class Node: Hashable, Identifiable, ObservableObject {
    var id = UUID()
    var content = "루트"
    @Published var nextNodes = [Node]()

    init(content: String = "루트") {
        self.content = content
    }

    static func == (lhs: Node, rhs: Node) -> Bool {
        lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

class MapList: ObservableObject {
    @Published var maps = [MapInfo]()
}

struct ContentView: View {
    @State private var isAppending = false
    @State private var newMapTitle = ""
    @StateObject private var mapList = MapList()

    var body: some View {
        NavigationStack {
            List {
                ForEach($mapList.maps) { $mapInfo in
                    NavigationLink(mapInfo.title) {
                        MapView(mapInfo: $mapInfo)
                    }
                }
            }
            .toolbar {
                Button {
                    isAppending = true
                } label: {
                    Image(systemName: "plus")
                }
            }
            .alert("새로운 맵 추가", isPresented: $isAppending) {
                TextField("새로 추가할 맵의 이름을 입력하세요.", text: $newMapTitle)
                Button("취소", role: .cancel) {}
                Button("확인") {
                    mapList.maps.append(MapInfo(title: newMapTitle, rootNode: Node()))
                }
            }
        }
    }
}

struct MapView: View {
    @Binding var mapInfo: MapInfo

    var body: some View {
//        ScrollView(.horizontal) {
        VStack {
            Spacer()
            HStack {
                Text(mapInfo.rootNode.content)
                    .background(.blue)
                VStack {
                    Text("\(mapInfo.rootNode.nextNodes.count)")
                    ForEach(mapInfo.rootNode.nextNodes) { next in
                        Text(next.content)
                            .backgroundStyle(.yellow)
                        Text("aa")
                    }
                }
            }
            Spacer()
        }
        .toolbar {
            Button {
                mapInfo.rootNode.nextNodes.append(Node(content: "Child"))
            } label: {
                Image(systemName: "plus")
            }
        }
    }
}

#Preview {
    ContentView()
}
