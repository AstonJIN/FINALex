#!/usr/bin/env python3
"""
添加 RAGService.swift 和 rag_index.json 到 Xcode 项目
"""
import re
import uuid

def generate_uuid():
    """生成 Xcode 风格的 24 字符 UUID"""
    return uuid.uuid4().hex[:24].upper()

def add_files_to_xcode():
    pbxproj_path = 'FINALex.xcodeproj/project.pbxproj'

    with open(pbxproj_path, 'r', encoding='utf-8') as f:
        content = f.read()

    # 生成新的 UUID
    rag_service_file_ref = generate_uuid()
    rag_service_build_ref = generate_uuid()
    rag_index_file_ref = generate_uuid()
    rag_index_build_ref = generate_uuid()

    # 1. 添加 PBXFileReference
    file_ref_section = re.search(r'/\* Begin PBXFileReference section \*/(.*?)/\* End PBXFileReference section \*/', content, re.DOTALL)
    if file_ref_section:
        insert_pos = file_ref_section.end(1)
        new_refs = f"""		{rag_service_file_ref} /* RAGService.swift */ = {{isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = RAGService.swift; sourceTree = "<group>"; }};
		{rag_index_file_ref} /* rag_index.json */ = {{isa = PBXFileReference; lastKnownFileType = text.json; path = rag_index.json; sourceTree = "<group>"; }};
"""
        content = content[:insert_pos] + new_refs + content[insert_pos:]

    # 2. 添加到 Services 组
    services_group = re.search(r'([A-F0-9]{24}) /\* Services \*/ = \{[^}]*children = \((.*?)\);', content, re.DOTALL)
    if services_group:
        children_end = services_group.end(2)
        new_child = f"\n\t\t\t\t{rag_service_file_ref} /* RAGService.swift */,"
        content = content[:children_end] + new_child + content[children_end:]

    # 3. 添加 rag_index.json 到 FINALex 组
    finalex_group = re.search(r'([A-F0-9]{24}) /\* FINALex \*/ = \{[^}]*children = \((.*?)\);', content, re.DOTALL)
    if finalex_group:
        children_end = finalex_group.end(2)
        new_child = f"\n\t\t\t\t{rag_index_file_ref} /* rag_index.json */,"
        content = content[:children_end] + new_child + content[children_end:]

    # 4. 添加 PBXBuildFile
    build_file_section = re.search(r'/\* Begin PBXBuildFile section \*/(.*?)/\* End PBXBuildFile section \*/', content, re.DOTALL)
    if build_file_section:
        insert_pos = build_file_section.end(1)
        new_builds = f"""		{rag_service_build_ref} /* RAGService.swift in Sources */ = {{isa = PBXBuildFile; fileRef = {rag_service_file_ref} /* RAGService.swift */; }};
		{rag_index_build_ref} /* rag_index.json in Resources */ = {{isa = PBXBuildFile; fileRef = {rag_index_file_ref} /* rag_index.json */; }};
"""
        content = content[:insert_pos] + new_builds + content[insert_pos:]

    # 5. 添加到 PBXSourcesBuildPhase
    sources_phase = re.search(r'/\* Sources \*/ = \{[^}]*files = \((.*?)\);', content, re.DOTALL)
    if sources_phase:
        files_end = sources_phase.end(1)
        new_source = f"\n\t\t\t\t{rag_service_build_ref} /* RAGService.swift in Sources */,"
        content = content[:files_end] + new_source + content[files_end:]

    # 6. 添加到 PBXResourcesBuildPhase
    resources_phase = re.search(r'/\* Resources \*/ = \{[^}]*files = \((.*?)\);', content, re.DOTALL)
    if resources_phase:
        files_end = resources_phase.end(1)
        new_resource = f"\n\t\t\t\t{rag_index_build_ref} /* rag_index.json in Resources */,"
        content = content[:files_end] + new_resource + content[files_end:]

    # 保存修改
    with open(pbxproj_path, 'w', encoding='utf-8') as f:
        f.write(content)

    print("✅ 已添加 RAGService.swift 到 Sources")
    print("✅ 已添加 rag_index.json 到 Resources")
    print(f"   RAGService UUID: {rag_service_file_ref}")
    print(f"   rag_index UUID: {rag_index_file_ref}")

if __name__ == '__main__':
    add_files_to_xcode()
