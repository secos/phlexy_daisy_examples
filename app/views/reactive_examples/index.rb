# frozen_string_literal: true

class Views::ReactiveExamples::Index < Views::Base
  def initialize(current_path:)
    @current_path = current_path
  end

  def view_template
    render Views::Layouts::Components.new(title: "PhlexyDaisy - Reactive Examples", current_path: @current_path) do
      div(class: "container mx-auto p-6") do
        # Header
        div(class: "mb-8") do
          h1(class: "text-4xl font-bold mb-4") { "Reactive Examples" }
          p(class: "text-lg text-base-content/70") do
            plain "Explore how PhlexyDaisy components work with "
            strong { "HTMX" }
            plain ", "
            strong { "Hotwire Turbo" }
            plain ", and "
            strong { "Stimulus" }
            plain " for reactive user interfaces."
          end
        end

        # Navigation cards
        div(class: "grid grid-cols-1 md:grid-cols-3 gap-6") do
          reactive_example_card(
            title: "HTMX",
            description: "Dynamic content loading, form submission, and live search without writing JavaScript",
            href: "/reactive/htmx",
            icon: "🔄",
            features: [ "Content Loading", "Form Submission", "Live Search", "Indicators" ]
          )

          reactive_example_card(
            title: "Hotwire Turbo",
            description: "Fast navigation, frames, and streams for modern web applications",
            href: "/reactive/turbo",
            icon: "🚀",
            features: [ "Turbo Frames", "Turbo Streams", "Navigation", "Confirmations" ]
          )

          reactive_example_card(
            title: "Stimulus",
            description: "Modest JavaScript framework for enhancing HTML with behavior",
            href: "/reactive/stimulus",
            icon: "🎯",
            features: [ "Controllers", "Targets", "Actions", "Values & Classes" ]
          )
        end

        # Benefits section
        div(class: "mt-12") do
          div(class: "card bg-base-100 shadow-xl") do
            div(class: "card-body") do
              h2(class: "card-title text-2xl mb-4") { "Why Reactive Components?" }

              div(class: "grid grid-cols-1 md:grid-cols-2 gap-6") do
                div do
                  h3(class: "font-semibold mb-2") { "🎯 Better User Experience" }
                  p(class: "text-sm text-base-content/70") do
                    "Instant feedback, smooth interactions, and no full page reloads create a more engaging experience."
                  end
                end

                div do
                  h3(class: "font-semibold mb-2") { "⚡ Improved Performance" }
                  p(class: "text-sm text-base-content/70") do
                    "Load only what you need, when you need it. Reduce bandwidth and improve perceived performance."
                  end
                end

                div do
                  h3(class: "font-semibold mb-2") { "🛠️ Developer Friendly" }
                  p(class: "text-sm text-base-content/70") do
                    "PhlexyDaisy helper methods make it easy to add reactive behavior without complex JavaScript."
                  end
                end

                div do
                  h3(class: "font-semibold mb-2") { "🔧 Maintainable Code" }
                  p(class: "text-sm text-base-content/70") do
                    "Keep your reactive logic close to your components with clean, declarative syntax."
                  end
                end
              end
            end
          end
        end
      end
    end
  end

  private

  def reactive_example_card(title:, description:, href:, icon:, features:)
    div(class: "card bg-base-100 shadow-xl hover:shadow-2xl transition-shadow") do
      div(class: "card-body") do
        div(class: "flex items-start gap-4 mb-4") do
          div(class: "text-4xl") { icon }
          div do
            h2(class: "card-title text-xl") { title }
            p(class: "text-base-content/70 text-sm") { description }
          end
        end

        div(class: "mb-4") do
          h4(class: "font-semibold text-sm mb-2") { "Examples Include:" }
          ul(class: "text-sm text-base-content/70 space-y-1") do
            features.each do |feature|
              li(class: "flex items-center gap-2") do
                span(class: "text-success") { "✓" }
                span { feature }
              end
            end
          end
        end

        div(class: "card-actions justify-end") do
          a(href: href, class: "btn btn-primary btn-sm") { "View Examples" }
        end
      end
    end
  end
end
