# frozen_string_literal: true

class Views::ReactiveExamples::TurboFrameContent < Views::Base
  def view_template
    div(class: "p-4 bg-success/10 border border-success rounded-lg") do
      h3(class: "font-bold text-success mb-2") { "Frame Content Loaded!" }
      p(class: "text-sm") do
        plain "This content was loaded into a Turbo Frame at "
        strong { Time.current.strftime("%H:%M:%S") }
      end

      div(class: "mt-3") do
        span(class: "badge badge-success") { "✓ Turbo Frame" }
      end
    end
  end
end
