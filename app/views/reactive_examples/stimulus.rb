# frozen_string_literal: true

class Views::ReactiveExamples::Stimulus < Views::Base
  def initialize(current_path:)
    @current_path = current_path
  end

  def view_template
    render Views::Layouts::Components.new(title: "PhlexyDaisy - Stimulus Examples", current_path: @current_path) do
      div(class: "container mx-auto p-6") do
        # Header
        div(class: "mb-8") do
          h1(class: "text-4xl font-bold mb-4") { "Stimulus Examples" }
          p(class: "text-lg text-base-content/70") do
            plain "Discover how PhlexyDaisy components work with Stimulus controllers for enhanced interactivity."
          end
        end

        PhlexyDaisy::Alert(color: "warning") do
          "Stimulus is not fully supported in PhlexyDaisy yet."
        end

        div(class: "space-y-8") do
          # Example 1: Toggle Visibility
          ExampleSection(
            title: "1. Toggle Visibility",
            description: "Show/hide content with Stimulus controller"
          ) do
            div(class: "grid grid-cols-1 lg:grid-cols-2 gap-6") do
              # Using helper methods
              div do
                h4(class: "font-semibold mb-3") { "Using Helper Methods" }

                Components::CodeExample(title: "Toggle controller with helper methods") do
                  div(**stimulus_attrs(
                    controller: "toggle",
                    values: { visible: false }
                  ), class: "space-y-4") do
                    PhlexyDaisy::Button(
                      color: "primary",
                      stimulus: {
                        action: "click->toggle#toggle"
                      }
                    ) { "Toggle Content" }

                    div(**stimulus_attrs(
                      target: "content"
                    ), class: "p-4 bg-base-200 rounded-lg hidden") do
                      p { "This content can be toggled!" }
                    end
                  end
                end
              end

              # Manual attributes
              div do
                h4(class: "font-semibold mb-3") { "Manual Attributes" }

                Components::CodeExample(title: "Toggle controller with manual attributes") do
                  div(
                    "data-controller": "toggle",
                    "data-toggle-visible-value": "false",
                    class: "space-y-4"
                  ) do
                    button(
                      class: "btn btn-secondary",
                      "data-action": "click->toggle#toggle"
                    ) { "Toggle Content" }

                    div(
                      "data-toggle-target": "content",
                      class: "p-4 bg-base-200 rounded-lg hidden"
                    ) do
                      p { "This content can be toggled!" }
                    end
                  end
                end
              end
            end
          end

          # Example 2: Form Validation
          ExampleSection(
            title: "2. Form Validation",
            description: "Real-time form validation with Stimulus"
          ) do
            div(class: "grid grid-cols-1 lg:grid-cols-2 gap-6") do
              # Using helper methods
              div do
                h4(class: "font-semibold mb-3") { "Using Helper Methods" }

                Components::CodeExample(title: "Form validation with helper methods") do
                  form(**stimulus_attrs(
                    controller: "form-validation",
                    values: { valid: false }
                  ), class: "space-y-4") do
                    div do
                      label(class: "label") { span(class: "label-text") { "Email" } }
                      input(
                        **stimulus_attrs(
                          target: "email",
                          action: "input->form-validation#validateEmail"
                        ),
                        type: "email",
                        class: "input input-bordered w-full",
                        placeholder: "your@email.com"
                      )
                      div(**stimulus_attrs(
                        target: "emailError"
                      ), class: "text-error text-sm hidden") do
                        "Please enter a valid email"
                      end
                    end

                    PhlexyDaisy::Button(
                      color: "primary",
                      type: "submit",
                      stimulus: {
                        target: "submitButton"
                      },
                      disabled: true
                    ) { "Submit" }
                  end
                end
              end

              # Manual attributes
              div do
                h4(class: "font-semibold mb-3") { "Manual Attributes" }

                Components::CodeExample(title: "Form validation with manual attributes") do
                  form(
                    "data-controller": "form-validation",
                    "data-form-validation-valid-value": "false",
                    class: "space-y-4"
                  ) do
                    div do
                      label(class: "label") { span(class: "label-text") { "Email" } }
                      input(
                        type: "email",
                        class: "input input-bordered w-full",
                        placeholder: "your@email.com",
                        "data-form-validation-target": "email",
                        "data-action": "input->form-validation#validateEmail"
                      )
                      div(
                        "data-form-validation-target": "emailError",
                        class: "text-error text-sm hidden"
                      ) { "Please enter a valid email" }
                    end

                    button(
                      type: "submit",
                      class: "btn btn-secondary",
                      "data-form-validation-target": "submitButton",
                      disabled: true
                    ) { "Submit" }
                  end
                end
              end
            end
          end

          # Example 3: Counter with Classes
          ExampleSection(
            title: "3. Counter with CSS Classes",
            description: "Dynamic styling with Stimulus CSS classes"
          ) do
            div(class: "grid grid-cols-1 lg:grid-cols-2 gap-6") do
              # Using helper methods
              div do
                h4(class: "font-semibold mb-3") { "Using Helper Methods" }

                Components::CodeExample(title: "Counter with CSS classes helper") do
                  div(**stimulus_attrs(
                    controller: "counter",
                    values: { count: 0 },
                    classes: {
                      positive: "text-success",
                      negative: "text-error",
                      zero: "text-base-content"
                    }
                  ), class: "space-y-4") do
                    div(class: "flex gap-2") do
                      PhlexyDaisy::Button(
                        color: "error",
                        size: "sm",
                        stimulus: {
                          action: "click->counter#decrement"
                        }
                      ) { "-" }

                      div(**stimulus_attrs(
                        target: "display"
                      ), class: "text-2xl font-bold px-4") { "0" }

                      PhlexyDaisy::Button(
                        color: "success",
                        size: "sm",
                        stimulus: {
                          action: "click->counter#increment"
                        }
                      ) { "+" }
                    end
                  end
                end
              end

              # Manual attributes
              div do
                h4(class: "font-semibold mb-3") { "Manual Attributes" }

                Components::CodeExample(title: "Counter with manual CSS class attributes") do
                  div(
                    "data-controller": "counter",
                    "data-counter-count-value": "0",
                    "data-counter-positive-class": "text-success",
                    "data-counter-negative-class": "text-error",
                    "data-counter-zero-class": "text-base-content",
                    class: "space-y-4"
                  ) do
                    div(class: "flex gap-2") do
                      button(
                        class: "btn btn-error btn-sm",
                        "data-action": "click->counter#decrement"
                      ) { "-" }

                      div(
                        "data-counter-target": "display",
                        class: "text-2xl font-bold px-4"
                      ) { "0" }

                      button(
                        class: "btn btn-success btn-sm",
                        "data-action": "click->counter#increment"
                      ) { "+" }
                    end
                  end
                end
              end
            end
          end

          # Example 4: Multiple Controllers
          ExampleSection(
            title: "4. Multiple Controllers",
            description: "Using multiple Stimulus controllers together"
          ) do
            div(class: "grid grid-cols-1 lg:grid-cols-2 gap-6") do
              # Using helper methods
              div do
                h4(class: "font-semibold mb-3") { "Using Helper Methods" }

                Components::CodeExample(title: "Multiple controllers with helper methods") do
                  div(**stimulus_attrs(
                    controller: [ "dropdown", "keyboard" ],
                    values: { open: false }
                  ), class: "space-y-4") do
                    PhlexyDaisy::Button(
                      color: "primary",
                      stimulus: {
                        action: [ "click->dropdown#toggle", "keydown.escape->dropdown#close" ]
                      }
                    ) { "Open Dropdown" }

                    div(**stimulus_attrs(
                      target: "menu"
                    ), class: "menu bg-base-200 rounded-lg w-56 hidden") do
                      li { a { "Item 1" } }
                      li { a { "Item 2" } }
                      li { a { "Item 3" } }
                    end
                  end
                end
              end

              # Manual attributes
              div do
                h4(class: "font-semibold mb-3") { "Manual Attributes" }

                Components::CodeExample(title: "Multiple controllers with manual attributes") do
                  div(
                    "data-controller": "dropdown keyboard",
                    "data-dropdown-open-value": "false",
                    class: "space-y-4"
                  ) do
                    button(
                      class: "btn btn-secondary",
                      "data-action": "click->dropdown#toggle keydown.escape->dropdown#close"
                    ) { "Open Dropdown" }

                    div(
                      "data-dropdown-target": "menu",
                      class: "menu bg-base-200 rounded-lg w-56 hidden"
                    ) do
                      li { a { "Item 1" } }
                      li { a { "Item 2" } }
                      li { a { "Item 3" } }
                    end
                  end
                end
              end
            end
          end

          # Helper Methods Reference
          div(class: "card bg-base-100 shadow-xl") do
            div(class: "card-body") do
              h2(class: "card-title text-2xl mb-4") { "Stimulus Helper Methods Reference" }

              p(class: "mb-4") do
                "The "
                code(class: "bg-base-200 px-2 py-1 rounded") { "stimulus_attrs" }
                " helper method provides a clean way to add Stimulus attributes to any element:"
              end

              div(class: "mockup-code") do
                pre(data_prefix: "$") do
                  code do
                    plain "stimulus_attrs(\n"
                    plain "  controller: \"dropdown\",              # data-controller\n"
                    plain "  # OR multiple controllers:\n"
                    plain "  controller: [\"dropdown\", \"keyboard\"], # data-controller=\"dropdown keyboard\"\n"
                    plain "\n"
                    plain "  action: \"click->dropdown#toggle\",    # data-action\n"
                    plain "  # OR multiple actions:\n"
                    plain "  action: [                            # data-action=\"click->dropdown#toggle keydown.escape->dropdown#close\"\n"
                    plain "    \"click->dropdown#toggle\",\n"
                    plain "    \"keydown.escape->dropdown#close\"\n"
                    plain "  ],\n"
                    plain "\n"
                    plain "  target: \"menu\",                      # data-dropdown-target=\"menu\"\n"
                    plain "  # OR multiple targets:\n"
                    plain "  target: [\"menu\", \"button\"],          # data-dropdown-target=\"menu button\"\n"
                    plain "\n"
                    plain "  values: {                            # data-dropdown-*-value\n"
                    plain "    open: false,                       # data-dropdown-open-value=\"false\"\n"
                    plain "    delay: 300                         # data-dropdown-delay-value=\"300\"\n"
                    plain "  },\n"
                    plain "\n"
                    plain "  classes: {                           # data-dropdown-*-class\n"
                    plain "    open: \"block\",                     # data-dropdown-open-class=\"block\"\n"
                    plain "    closed: \"hidden\"                   # data-dropdown-closed-class=\"hidden\"\n"
                    plain "  }\n"
                    plain ")"
                  end
                end
              end

              div(class: "mt-6") do
                h3(class: "text-lg font-semibold mb-2") { "Common Stimulus Patterns" }

                div(class: "space-y-4") do
                  div do
                    h4(class: "font-medium mb-2") { "Simple toggle controller:" }
                    div(class: "mockup-code") do
                      pre do
                        code do
                          plain "div(**stimulus_attrs(controller: \"toggle\")) do\n"
                          plain "  PhlexyDaisy::Button(\n"
                          plain "    stimulus: { action: \"click->toggle#toggle\" }\n"
                          plain "  ) { \"Toggle\" }\n"
                          plain "\n"
                          plain "  div(**stimulus_attrs(target: \"content\"), class: \"hidden\") do\n"
                          plain "    \"Hidden content\"\n"
                          plain "  end\n"
                          plain "end"
                        end
                      end
                    end
                  end

                  div do
                    h4(class: "font-medium mb-2") { "Form with auto-submit:" }
                    div(class: "mockup-code") do
                      pre do
                        code do
                          plain "form(**stimulus_attrs(\n"
                          plain "  controller: \"auto-submit\",\n"
                          plain "  values: { delay: 500 }\n"
                          plain ")) do\n"
                          plain "  input(\n"
                          plain "    **stimulus_attrs(\n"
                          plain "      action: \"input->auto-submit#schedule\"\n"
                          plain "    ),\n"
                          plain "    type: \"text\",\n"
                          plain "    class: \"input input-bordered\"\n"
                          plain "  )\n"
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
