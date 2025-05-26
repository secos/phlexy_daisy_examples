# frozen_string_literal: true

class Views::Layouts::Application < Views::Base
  include Phlex::Rails::Helpers::CSRFMetaTags
  include Phlex::Rails::Helpers::CSPMetaTag

  def initialize(title: "DaisyUI Components")
    @title = title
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
      end

      body(class: "min-h-screen bg-base-100 text-base-content", &)
    end
  end
end
