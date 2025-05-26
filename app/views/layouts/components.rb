# frozen_string_literal: true

class Views::Layouts::Components < Views::Base
  include Phlex::Rails::Helpers::CSRFMetaTags
  include Phlex::Rails::Helpers::CSPMetaTag
  include Components

  def initialize(title: "DaisyUI Components", current_path: nil)
    @title = title
    @current_path = current_path
  end

  def view_template(&)
    doctype

    html(data_theme: "light") do
      head do
        title { @title }
        meta(charset: "utf-8")
        meta(name: "viewport", content: "width=device-width,initial-scale=1")

        # daisyUI CSS
        link(href: "https://cdn.jsdelivr.net/npm/daisyui@5", rel: "stylesheet", type: "text/css")
        script(src: "https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4")

        # Rails assets
        csrf_meta_tags
        csp_meta_tag

        # JavaScript for code examples
        script do
          raw safe(<<~JS)
            function toggleCode(id) {
              const example = document.getElementById(id + '-example');
              const code = document.getElementById(id + '-code');
              const icon = document.getElementById(id + '-icon');
              const text = document.getElementById(id + '-text');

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

      body(class: "min-h-screen bg-base-100 text-base-content") do
        div(class: "flex") do
          # Sidebar Navigation
          ComponentsNavigation(current_path: @current_path)

          # Main Content
          main(class: "flex-1 min-h-screen") do
            yield
          end
        end
      end
    end
  end
end
