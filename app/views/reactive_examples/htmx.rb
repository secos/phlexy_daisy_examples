# frozen_string_literal: true

class Views::ReactiveExamples::Htmx < Views::Base
  def initialize(current_path:)
    @current_path = current_path
  end

  def view_template
    render Views::Layouts::Components.new(title: "PhlexyDaisy - HTMX Examples", current_path: @current_path) do
      script(src: "https://unpkg.com/htmx.org@2.0.4")

      div(class: "container mx-auto p-6") do
        # Header
        div(class: "mb-8") do
          h1(class: "text-4xl font-bold mb-4") { "HTMX Examples" }
          p(class: "text-lg text-base-content/70") do
            plain "See how PhlexyDaisy components work with HTMX for dynamic, reactive interfaces."
          end
        end

        PhlexyDaisy::Alert(color: "warning") do
          "HTMX is not fully supported in PhlexyDaisy yet."
        end

        div(class: "space-y-8") do
          # Example 1: Simple Content Loading
          ExampleSection(
            title: "1. Simple Content Loading",
            description: "Load content dynamically with a button click"
          ) do
            div(class: "grid grid-cols-1 lg:grid-cols-2 gap-6") do
              # Using helper methods
              div do
                h4(class: "font-semibold mb-3") { "Using Helper Methods" }
                div(class: "space-y-4") do
                  Components::CodeExample(title: "Button with HTMX helper") do
                    PhlexyDaisy::Button(
                      color: "primary",
                      htmx: {
                        get: "/api/htmx/load_content",
                        target: "#content-result-1",
                        indicator: "#loading-1"
                      }
                    ) { "Load Content" }
                  end

                  div(id: "loading-1", class: "loading loading-spinner loading-sm htmx-indicator")
                  div(id: "content-result-1", class: "p-4 bg-base-200 rounded-lg min-h-[60px]") do
                    p(class: "text-base-content/50") { "Content will appear here..." }
                  end
                end
              end

              # Manual attributes
              div do
                h4(class: "font-semibold mb-3") { "Manual Attributes" }
                div(class: "space-y-4") do
                  Components::CodeExample(title: "Button with manual HTMX attributes") do
                    button(
                      class: "btn btn-secondary",
                      "hx-get": "/api/htmx/load_content",
                      "hx-target": "#content-result-2",
                      "hx-indicator": "#loading-2"
                    ) { "Load Content" }
                  end

                  div(id: "loading-2", class: "loading loading-spinner loading-sm htmx-indicator")
                  div(id: "content-result-2", class: "p-4 bg-base-200 rounded-lg min-h-[60px]") do
                    p(class: "text-base-content/50") { "Content will appear here..." }
                  end
                end
              end
            end
          end

          # Example 2: Form Submission
          ExampleSection(
            title: "2. Form Submission",
            description: "Submit forms without page refresh"
          ) do
            div(class: "grid grid-cols-1 lg:grid-cols-2 gap-6") do
              # Using helper methods
              div do
                h4(class: "font-semibold mb-3") { "Using Helper Methods" }

                Components::CodeExample(title: "Form with HTMX helper") do
                  form(**htmx_attrs(
                    post: "/api/htmx/form_submit",
                    target: "#form-result-1",
                    swap: "innerHTML"
                  ), class: "space-y-4") do
                    div do
                      label(class: "label") { span(class: "label-text") { "Name" } }
                      input(type: "text", name: "name", class: "input input-bordered w-full", placeholder: "Your name")
                    end

                    div do
                      label(class: "label") { span(class: "label-text") { "Email" } }
                      input(type: "email", name: "email", class: "input input-bordered w-full", placeholder: "your@email.com")
                    end

                    PhlexyDaisy::Button(color: "primary", type: "submit") { "Submit" }
                  end
                end

                div(id: "form-result-1", class: "mt-4")
              end

              # Manual attributes
              div do
                h4(class: "font-semibold mb-3") { "Manual Attributes" }

                Components::CodeExample(title: "Form with manual HTMX attributes") do
                  form(
                    "hx-post": "/api/htmx/form_submit",
                    "hx-target": "#form-result-2",
                    "hx-swap": "innerHTML",
                    class: "space-y-4"
                  ) do
                    div do
                      label(class: "label") { span(class: "label-text") { "Name" } }
                      input(type: "text", name: "name", class: "input input-bordered w-full", placeholder: "Your name")
                    end

                    div do
                      label(class: "label") { span(class: "label-text") { "Email" } }
                      input(type: "email", name: "email", class: "input input-bordered w-full", placeholder: "your@email.com")
                    end

                    button(type: "submit", class: "btn btn-secondary") { "Submit" }
                  end
                end

                div(id: "form-result-2", class: "mt-4")
              end
            end
          end

          # Example 3: Live Search
          ExampleSection(
            title: "3. Live Search",
            description: "Search with real-time results"
          ) do
            div(class: "grid grid-cols-1 lg:grid-cols-2 gap-6") do
              # Using helper methods
              div do
                h4(class: "font-semibold mb-3") { "Using Helper Methods" }
                div(class: "space-y-4") do
                  Components::CodeExample(title: "Search input with HTMX helper") do
                    input(
                      **htmx_attrs(
                        get: "/api/htmx/search",
                        target: "#search-results-1",
                        trigger: "keyup changed delay:300ms"
                      ),
                      type: "text",
                      name: "q",
                      placeholder: "Search phones...",
                      class: "input input-bordered w-full"
                    )
                  end

                  div(id: "search-results-1", class: "bg-base-200 rounded-lg min-h-[100px]") do
                    p(class: "p-4 text-base-content/50") { "Start typing to search..." }
                  end
                end
              end

              # Manual attributes
              div do
                h4(class: "font-semibold mb-3") { "Manual Attributes" }
                div(class: "space-y-4") do
                  Components::CodeExample(title: "Search input with manual HTMX attributes") do
                    input(
                      type: "text",
                      name: "q",
                      placeholder: "Search phones...",
                      class: "input input-bordered w-full",
                      "hx-get": "/api/htmx/search",
                      "hx-target": "#search-results-2",
                      "hx-trigger": "keyup changed delay:300ms"
                    )
                  end

                  div(id: "search-results-2", class: "bg-base-200 rounded-lg min-h-[100px]") do
                    p(class: "p-4 text-base-content/50") { "Start typing to search..." }
                  end
                end
              end
            end
          end

          # Helper Methods Reference
          div(class: "card bg-base-100 shadow-xl") do
            div(class: "card-body") do
              h2(class: "card-title text-2xl mb-4") { "HTMX Helper Methods Reference" }

              p(class: "mb-4") do
                "The "
                code(class: "bg-base-200 px-2 py-1 rounded") { "htmx_attrs" }
                " helper method provides a clean way to add HTMX attributes to any element:"
              end

              div(class: "mockup-code") do
                pre(data_prefix: "$") do
                  code do
                    plain "htmx_attrs(\n"
                    plain "  get: \"/api/endpoint\",        # hx-get\n"
                    plain "  post: \"/api/endpoint\",       # hx-post\n"
                    plain "  target: \"#target-element\",   # hx-target\n"
                    plain "  swap: \"innerHTML\",           # hx-swap\n"
                    plain "  trigger: \"click\",            # hx-trigger\n"
                    plain "  indicator: \"#loading\",       # hx-indicator\n"
                    plain "  confirm: \"Are you sure?\",    # hx-confirm\n"
                    plain "  include: \"#form-data\"        # hx-include\n"
                    plain ")"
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

  def ExampleSection(title:, description:, &content)
    div(class: "card bg-base-100 shadow-xl") do
      div(class: "card-body") do
        h2(class: "card-title text-xl mb-2") { title }
        p(class: "text-base-content/70 mb-6") { description }
        yield
      end
    end
  end
end
