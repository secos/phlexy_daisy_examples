# frozen_string_literal: true

class Views::ReactiveExamples::Turbo < Views::Base
  def initialize(current_path:)
    @current_path = current_path
  end

  def view_template
    render Views::Layouts::Components.new(title: "PhlexyDaisy - Turbo Examples", current_path: @current_path) do
      div(class: "container mx-auto p-6") do
        # Header
        div(class: "mb-8") do
          h1(class: "text-4xl font-bold mb-4") { "Turbo Examples" }
          p(class: "text-lg text-base-content/70") do
            plain "Learn how PhlexyDaisy components work with Hotwire Turbo for fast navigation, frames, and streams."
          end
        end

        PhlexyDaisy::Alert(color: "warning") do
          "Turbo is not fully supported in PhlexyDaisy yet."
        end

        div(class: "space-y-8") do
          # Example 1: Turbo Frames
          ExampleSection(
            title: "1. Turbo Frames",
            description: "Load content into specific frames without full page refresh"
          ) do
            div(class: "grid grid-cols-1 lg:grid-cols-2 gap-6") do
              # Using helper methods
              div do
                h4(class: "font-semibold mb-3") { "Using Helper Methods" }
                div(class: "space-y-4") do
                  Components::CodeExample(title: "Button with Turbo frame helper") do
                    PhlexyDaisy::Button(
                      color: "primary",
                      turbo: {
                        frame: "content-frame-1"
                      },
                      href: "/api/turbo/frame_content"
                    ) { "Load Frame Content" }
                  end

                  # Turbo Frame
                  turbo_frame_tag("content-frame-1", class: "block p-4 bg-base-200 rounded-lg min-h-[100px]") do
                    p(class: "text-base-content/50") { "Frame content will appear here..." }
                  end
                end
              end

              # Manual attributes
              div do
                h4(class: "font-semibold mb-3") { "Manual Attributes" }
                div(class: "space-y-4") do
                  Components::CodeExample(title: "Link with manual Turbo frame attributes") do
                    a(
                      href: "/api/turbo/frame_content",
                      class: "btn btn-secondary",
                      "data-turbo-frame": "content-frame-2"
                    ) { "Load Frame Content" }
                  end

                  # Turbo Frame
                  turbo_frame_tag("content-frame-2", class: "block p-4 bg-base-200 rounded-lg min-h-[100px]") do
                    p(class: "text-base-content/50") { "Frame content will appear here..." }
                  end
                end
              end
            end
          end

          # Example 2: Turbo Stream Updates
          ExampleSection(
            title: "2. Turbo Stream Updates",
            description: "Update page content using Turbo Streams"
          ) do
            div(class: "grid grid-cols-1 lg:grid-cols-2 gap-6") do
              # Using helper methods
              div do
                h4(class: "font-semibold mb-3") { "Using Helper Methods" }
                div(class: "space-y-4") do
                  Components::CodeExample(title: "Form with Turbo stream helper") do
                    form(**turbo_attrs(
                      stream: true
                    ), action: "/api/turbo/stream_update", method: "post", class: "space-y-4") do
                      PhlexyDaisy::Button(color: "primary", type: "submit") { "Update via Stream" }
                    end
                  end

                  div(id: "turbo-target", class: "p-4 bg-base-200 rounded-lg") do
                    p { "Content will be updated here via Turbo Stream..." }
                  end
                end
              end

              # Manual attributes
              div do
                h4(class: "font-semibold mb-3") { "Manual Attributes" }
                div(class: "space-y-4") do
                  Components::CodeExample(title: "Form with manual Turbo stream attributes") do
                    form(
                      action: "/api/turbo/stream_update",
                      method: "post",
                      "data-turbo-stream": true,
                      class: "space-y-4"
                    ) do
                      button(type: "submit", class: "btn btn-secondary") { "Update via Stream" }
                    end
                  end

                  div(id: "turbo-target", class: "p-4 bg-base-200 rounded-lg") do
                    p { "Content will be updated here via Turbo Stream..." }
                  end
                end
              end
            end
          end

          # Example 3: Turbo Confirmation
          ExampleSection(
            title: "3. Turbo Confirmation",
            description: "Add confirmation dialogs to Turbo actions"
          ) do
            div(class: "grid grid-cols-1 lg:grid-cols-2 gap-6") do
              # Using helper methods
              div do
                h4(class: "font-semibold mb-3") { "Using Helper Methods" }
                div(class: "space-y-4") do
                  Components::CodeExample(title: "Button with Turbo confirmation helper") do
                    PhlexyDaisy::Button(
                      color: "error",
                      turbo: {
                        method: "delete",
                        confirm: "Are you sure you want to delete this item?"
                      },
                      href: "#"
                    ) { "Delete Item" }
                  end
                end
              end

              # Manual attributes
              div do
                h4(class: "font-semibold mb-3") { "Manual Attributes" }
                div(class: "space-y-4") do
                  Components::CodeExample(title: "Link with manual Turbo confirmation attributes") do
                    a(
                      href: "#",
                      class: "btn btn-error",
                      "data-turbo-method": "delete",
                      "data-turbo-confirm": "Are you sure you want to delete this item?"
                    ) { "Delete Item" }
                  end
                end
              end
            end
          end

          # Example 4: Turbo Navigation
          ExampleSection(
            title: "4. Turbo Navigation Actions",
            description: "Control how Turbo handles navigation"
          ) do
            div(class: "grid grid-cols-1 lg:grid-cols-2 gap-6") do
              # Using helper methods
              div do
                h4(class: "font-semibold mb-3") { "Using Helper Methods" }
                div(class: "space-y-4") do
                  Components::CodeExample(title: "Buttons with Turbo navigation helpers") do
                    div(class: "space-y-2") do
                      PhlexyDaisy::Button(
                        color: "accent",
                        turbo: {
                          action: "replace"
                        },
                        href: "/reactive/turbo"
                      ) { "Replace History" }

                      PhlexyDaisy::Button(
                        color: "secondary",
                        turbo: {
                          action: "advance"
                        },
                        href: "/reactive/turbo"
                      ) { "Advance History" }
                    end
                  end
                end
              end

              # Manual attributes
              div do
                h4(class: "font-semibold mb-3") { "Manual Attributes" }
                div(class: "space-y-4") do
                  Components::CodeExample(title: "Links with manual Turbo navigation attributes") do
                    div(class: "space-y-2") do
                      a(
                        href: "/reactive/turbo",
                        class: "btn btn-accent",
                        "data-turbo-action": "replace"
                      ) { "Replace History" }

                      a(
                        href: "/reactive/turbo",
                        class: "btn btn-secondary",
                        "data-turbo-action": "advance"
                      ) { "Advance History" }
                    end
                  end
                end
              end
            end
          end

          # Helper Methods Reference
          div(class: "card bg-base-100 shadow-xl") do
            div(class: "card-body") do
              h2(class: "card-title text-2xl mb-4") { "Turbo Helper Methods Reference" }

              p(class: "mb-4") do
                "The "
                code(class: "bg-base-200 px-2 py-1 rounded") { "turbo_attrs" }
                " helper method provides a clean way to add Turbo attributes to any element:"
              end

              div(class: "mockup-code") do
                pre(data_prefix: "$") do
                  code do
                    plain "turbo_attrs(\n"
                    plain "  frame: \"frame-id\",           # data-turbo-frame\n"
                    plain "  action: \"replace\",           # data-turbo-action\n"
                    plain "  method: \"delete\",            # data-turbo-method\n"
                    plain "  confirm: \"Are you sure?\",    # data-turbo-confirm\n"
                    plain "  stream: true                 # data-turbo-stream\n"
                    plain ")"
                  end
                end
              end

              div(class: "mt-6") do
                h3(class: "text-lg font-semibold mb-2") { "Common Turbo Patterns" }

                div(class: "space-y-4") do
                  div do
                    h4(class: "font-medium mb-2") { "Turbo Frame with lazy loading:" }
                    div(class: "mockup-code") do
                      pre do
                        code do
                          plain "turbo_frame_tag(\"lazy-frame\", src: \"/api/slow_content\") do\n"
                          plain "  div(class: \"loading loading-spinner\") { \"Loading...\" }\n"
                          plain "end"
                        end
                      end
                    end
                  end

                  div do
                    h4(class: "font-medium mb-2") { "Form with Turbo Stream response:" }
                    div(class: "mockup-code") do
                      pre do
                        code do
                          plain "form(**turbo_attrs(stream: true), action: \"/comments\", method: \"post\") do\n"
                          plain "  # form fields...\n"
                          plain "  PhlexyDaisy::Button(type: \"submit\") { \"Submit\" }\n"
                          plain "end"
                        end
                      end
                    end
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
