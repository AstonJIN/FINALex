#!/usr/bin/env ruby
require 'xcodeproj'

project_path = 'FINALex.xcodeproj'
project = Xcodeproj::Project.open(project_path)

# 获取主 target
target = project.targets.first

# 添加 RAGService.swift
services_group = project.main_group['FINALex']['Services']
if services_group
  rag_service_ref = services_group.new_reference('Services/RAGService.swift')
  target.add_file_references([rag_service_ref])
  puts "✅ 已添加 RAGService.swift"
end

# 添加 rag_index.json 到 Resources
resources_group = project.main_group['FINALex']
rag_index_ref = resources_group.new_reference('rag_index.json')
rag_index_ref.last_known_file_type = 'text.json'
target.resources_build_phase.add_file_reference(rag_index_ref)
puts "✅ 已添加 rag_index.json 到 Resources"

project.save
puts "✅ 项目文件已保存"
