# frozen_string_literal: true

class Components::CodeExample < Components::Base
  def initialize(title:,  **attributes)
    @title = title
    @attributes = attributes
    @id = "code-example-#{SecureRandom.hex(4)}"
  end

  def view_template(&block)
    # Extract code from the block if no manual code was provided
    @code = extract_block_source(&block)

    PhlexyDaisy::Card(**mix({ variant: "border", class: "bg-base-100" }, @attributes)) do |card|
      card.body do
        card.title { @title }


        card.body(class: "w-full grid grid-cols-1 md:grid-cols-2 gap-4") do
          div do
            # Example content
            yield if block_given?
          end

          div do
            # Code content (hidden by default)
            pre(class: "bg-base-200 p-4 rounded text-sm overflow-x-auto border") do
              code { @code.strip }
            end
          end
        end
      end
    end
  end

  private

  def extract_block_source(&block)
    return "# No block provided" unless block

    # Get the source location of the block
    source_location = block.binding.local_variable_get(:block).source_location
    return "# Could not determine source location" unless source_location

    file_path, start_line = source_location

    begin
      # Read the file content
      file_content = File.readlines(file_path)

      # Find the block content starting from the line where the block is defined
      block_lines = []
      current_line = start_line - 1 # Convert to 0-based index
      brace_count = 0
      do_count = 0
      in_block = false

      while current_line < file_content.length
        line = file_content[current_line]

        # Look for the start of our block
        if !in_block && (line.include?(" do") || line.include?("{"))
          in_block = true
          # Extract just the block content, not the method call
          if line.include?(" do")
            do_count = 1
            # Start capturing from the next line for 'do' blocks
            current_line += 1
            next
          elsif line.include?("{")
            brace_count = line.count("{") - line.count("}")
            if brace_count > 0
              # For single-line blocks, capture the content inside braces
              block_content = line[line.index("{")+1..line.rindex("}")-1] if line.include?("}")
              return block_content.strip if block_content
              # For multi-line blocks, start capturing from next line
              current_line += 1
              next
            end
          end
        end

        if in_block
          # Count braces and do/end pairs
          if do_count > 0
            do_count += line.scan(/\bdo\b/).length
            do_count -= line.scan(/\bend\b/).length

            if do_count == 0
              break # End of block
            else
              block_lines << line.rstrip
            end
          elsif brace_count > 0
            brace_count += line.count("{") - line.count("}")

            if brace_count == 0
              # Last line of block, extract content before closing brace
              if line.include?("}")
                content = line[0...line.rindex("}")].rstrip
                block_lines << content if content.length > 0
              end
              break
            else
              block_lines << line.rstrip
            end
          end
        end

        current_line += 1
      end

      # Clean up the captured lines
      if block_lines.any?
        # Remove common leading whitespace
        min_indent = block_lines.reject(&:empty?).map { |line| line.match(/^\s*/)[0].length }.min || 0
        cleaned_lines = block_lines.map { |line| line.empty? ? line : line[min_indent..-1] || line }
        return cleaned_lines.join("\n")
      end

    rescue => e
      return "# Error reading source: #{e.message}"
    end

    "# Could not extract block source"
  end

  def javascript_toggle
    script do
      raw safe(<<~JS)
        function toggleCode(id) {
          const example = document.getElementById(id + '-example');
          const code = document.getElementById(id + '-code');
          const icon = document.getElementById(id + '-icon');
          const text = document.getElementById(id + '-text');
        #{'  '}
          if (code.classList.contains('hidden')) {
            example.classList.add('hidden');
            code.classList.remove('hidden');
            icon.textContent = '🎨';
            text.textContent = 'Show Example';
          } else {
            example.classList.remove('hidden');
            code.classList.add('hidden');
            icon.textContent = '👁️';
            text.textContent = 'Show Code';
          }
        }
      JS
    end
  end
end
