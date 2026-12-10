require "pathname"
require "yaml"

root = Pathname.new(__dir__).parent
skill = root.join("skills/growth-mobile")
entrypoint = skill.join("SKILL.md")
source_map = root.join("sources/README.md")

def check(condition, message)
  abort message unless condition
end

def heading_anchor(heading)
  heading.downcase.gsub(/[^\p{Alnum}_ -]/, "").tr(" ", "-")
end

frontmatter = entrypoint.read[/\A---\n(.*?)\n---\n/m, 1]
check(frontmatter, "SKILL.md needs YAML frontmatter")
metadata = YAML.safe_load(frontmatter)
check(metadata.is_a?(Hash), "Skill metadata must be a mapping")

name = metadata["name"]
check(name == skill.basename.to_s && name.match?(/\A[a-z0-9]+(?:-[a-z0-9]+)*\z/) &&
      name.length <= 64, "Skill name must match the folder and use hyphen case")
description = metadata["description"]
check(description.is_a?(String) && description.strip.length.between?(1, 1024),
      "Skill description must contain 1–1,024 characters")

%w[.agents .claude].each do |client_dir|
  alias_path = root.join(client_dir, "skills", name)
  check(alias_path.symlink? && !alias_path.readlink.absolute? && alias_path.directory? &&
        alias_path.realpath == skill.realpath,
        "#{alias_path.relative_path_from(root)} must link to the shared skill directory")
end

references = skill.glob("references/*.md").sort
expected_tactics = references.flat_map do |path|
  check(entrypoint.read.include?("(references/#{path.basename})"),
        "Unreachable reference: #{path.basename}")
  path.read.scan(/^## (\d{2}\. .+)$/).flatten.map do |heading|
    [heading[0, 2], "#{path.basename}##{heading_anchor(heading)}"]
  end
end.sort

ids = (1..25).map { |id| format("%02d", id) }
check(expected_tactics.map(&:first) == ids, "Playbooks must contain tactics 01–25 exactly once")
mapped_tactics = source_map.read.scan(
  %r{^\| (\d{2}) \| [1-9]\d*(?:–[1-9]\d*)? \| \[[^\]]+\]\(\.\./skills/growth-mobile/references/([^)]+)\) \|$}
)
check(mapped_tactics == expected_tactics, "Source map must link to each tactic's heading in order")

skill_documents = [entrypoint] + references
markdown_files = skill_documents + [root.join("README.md"), source_map] + root.glob("examples/*.md")
markdown_files.each do |path|
  path.read.scan(/\[[^\]\n]+\]\(([^)\s]+)\)/).flatten.each do |link|
    next if link.match?(/\A(?:https?:|mailto:)/)

    relative_path, anchor = link.split("#", 2)
    destination = relative_path.empty? ? path : path.dirname.join(relative_path)
    check(destination.exist?, "#{path.relative_path_from(root)} has a broken link: #{link}")
    if skill_documents.include?(path)
      check(destination.realpath.ascend.include?(skill.realpath),
            "#{path.relative_path_from(root)} links outside the installable skill: #{link}")
    end
    next unless anchor && destination.extname == ".md"

    headings = destination.read.scan(/^\#{1,6} (.+)$/).flatten
    check(headings.any? { |heading| heading_anchor(heading) == anchor },
          "#{path.relative_path_from(root)} has a broken anchor: #{link}")
  end
end

puts "Validated skill metadata, discovery links, Markdown links, and all #{ids.length} source mappings."
