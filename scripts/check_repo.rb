require "pathname"
require "yaml"

root = Pathname.new(__dir__).parent
skill = root.join(".agents/skills/growth-mobile")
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

interface = YAML.safe_load(skill.join("agents/openai.yaml").read).fetch("interface")
check(interface.fetch("display_name").strip.length.positive?, "Set a display name")
check(interface.fetch("short_description").length.between?(25, 64),
      "Interface description must contain 25–64 characters")
check(interface.fetch("default_prompt").include?("$#{name}"),
      "Default prompt must invoke $#{name}")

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
  %r{^\| (\d{2}) \| [1-9]\d*(?:–[1-9]\d*)? \| \[[^\]]+\]\(\.\./\.agents/skills/growth-mobile/references/([^)]+)\) \|$}
)
check(mapped_tactics == expected_tactics, "Source map must link to each tactic's heading in order")

markdown_files = [root.join("README.md"), source_map, entrypoint] +
  references + root.glob("examples/*.md")
markdown_files.each do |path|
  path.read.scan(/\[[^\]\n]+\]\(([^)\s]+)\)/).flatten.each do |link|
    next if link.match?(/\A(?:https?:|mailto:)/)

    relative_path, anchor = link.split("#", 2)
    destination = relative_path.empty? ? path : path.dirname.join(relative_path)
    check(destination.exist?, "#{path.relative_path_from(root)} has a broken link: #{link}")
    next unless anchor && destination.extname == ".md"

    headings = destination.read.scan(/^\#{1,6} (.+)$/).flatten
    check(headings.any? { |heading| heading_anchor(heading) == anchor },
          "#{path.relative_path_from(root)} has a broken anchor: #{link}")
  end
end

puts "Validated skill metadata, Markdown links, and all #{ids.length} source mappings."
