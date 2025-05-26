# frozen_string_literal: true

class Views::Components::Forms < Views::Base
  include Components

  def initialize(current_path: nil)
    @current_path = current_path
  end

  def view_template
    render Views::Layouts::Components.new(title: "Forms - DaisyUI Components", current_path: @current_path) do
      div(class: "container mx-auto flex flex-col gap-8 px-4") do
        # Header
        header_section

        # Input Components
        Components::CodeExample(title: "Input Fields") do
          div(class: "grid grid-cols-1 md:grid-cols-2 gap-8") do
            form_example("Basic Inputs") do
              div(class: "flex flex-col space-y-6") do
                PhlexyDaisy::FormControl(class: "w-full space-x-2") do |fc|
                  fc.label_text { "Default Input" }
                  PhlexyDaisy::Input(placeholder: "Type here")
                end

                PhlexyDaisy::FormControl(class: "w-full space-x-2") do |fc|
                  fc.label_text { "Bordered Input" }
                  PhlexyDaisy::Input(variant: "bordered", placeholder: "Type here")
                end

                PhlexyDaisy::FormControl(class: "w-full space-x-2") do |fc|
                  fc.label_text { "Ghost Input" }
                  PhlexyDaisy::Input(variant: "ghost", placeholder: "Type here")
                end
              end
            end

            form_example("Input Colors") do
              div(class: "grid grid-cols-1 md:grid-cols-2 gap-4") do
                PhlexyDaisy::Input(color: "primary", placeholder: "Primary")
                PhlexyDaisy::Input(color: "secondary", placeholder: "Secondary")
                PhlexyDaisy::Input(color: "accent", placeholder: "Accent")
                PhlexyDaisy::Input(color: "success", placeholder: "Success")
                PhlexyDaisy::Input(color: "warning", placeholder: "Warning")
                PhlexyDaisy::Input(color: "error", placeholder: "Error")
              end
            end
          end
        end

        # Input Sizes
        Components::CodeExample(title: "Input Sizes") do
          form_example("Size Variants") do
            div(class: "grid grid-cols-1 md:grid-cols-2 gap-4") do
              PhlexyDaisy::Input(size: "xs", placeholder: "Extra Small")
              PhlexyDaisy::Input(size: "sm", placeholder: "Small")
              PhlexyDaisy::Input(placeholder: "Normal", class: "")
              PhlexyDaisy::Input(size: "lg", placeholder: "Large")
              PhlexyDaisy::Input(size: "xl", placeholder: "Extra Large")
            end
          end
        end

        # Textarea
        Components::CodeExample(title: "Textarea") do
          div(class: "grid grid-cols-1 md:grid-cols-2 gap-8") do
            form_example("Basic Textarea") do
              div(class: "flex flex-col space-y-4") do
                PhlexyDaisy::FormControl() do |fc|
                  fc.label_text { "Your message" }
                  PhlexyDaisy::Textarea(placeholder: "Type your message here...")
                end

                PhlexyDaisy::FormControl() do |fc|
                  fc.label_text { "Bordered Textarea" }
                  PhlexyDaisy::Textarea(variant: "bordered", placeholder: "Bordered style")
                end
              end
            end

            form_example("Textarea Colors") do
              div(class: "flex flex-col space-y-4") do
                PhlexyDaisy::Textarea(color: "primary", placeholder: "Primary textarea")
                PhlexyDaisy::Textarea(color: "success", placeholder: "Success textarea")
                PhlexyDaisy::Textarea(color: "error", placeholder: "Error textarea")
              end
            end
          end
        end

        # Select
        Components::CodeExample(title: "Select Dropdown") do
          div(class: "grid grid-cols-1 md:grid-cols-2 gap-8") do
            form_example("Basic Select") do
              div(class: "flex flex-col space-y-6") do
                label(class: "form-control w-full") do
                  div(class: "label") do
                    span(class: "label-text") { "Pick your favorite language" }
                  end
                  PhlexyDaisy::Select() do |select|
                    select.option(disabled: true, selected: true) { "Pick one" }
                    select.option { "Ruby" }
                    select.option { "JavaScript" }
                    select.option { "Python" }
                    select.option { "Go" }
                  end
                end

                label(class: "form-control w-full") do
                  div(class: "label") do
                    span(class: "label-text") { "Bordered Select" }
                  end
                  PhlexyDaisy::Select(variant: "bordered") do |select|
                    select.option(disabled: true, selected: true) { "Choose..." }
                    select.option { "Option 1" }
                    select.option { "Option 2" }
                    select.option { "Option 3" }
                  end
                end
              end
            end

            form_example("Select Colors & Sizes") do
              div(class: "flex flex-col space-y-4") do
                PhlexyDaisy::Select(color: "primary", size: "sm") do |select|
                  select.option(disabled: true, selected: true) { "Small Primary" }
                  select.option { "Option 1" }
                  select.option { "Option 2" }
                end

                PhlexyDaisy::Select(color: "success") do |select|
                  select.option(disabled: true, selected: true) { "Success Select" }
                  select.option { "Option 1" }
                  select.option { "Option 2" }
                end

                PhlexyDaisy::Select(color: "error", size: "lg") do |select|
                  select.option(disabled: true, selected: true) { "Large Error" }
                  select.option { "Option 1" }
                  select.option { "Option 2" }
                end
              end
            end
          end
        end

        # Checkboxes
        Components::CodeExample(title: "Checkboxes") do
          div(class: "grid grid-cols-1 md:grid-cols-2 gap-8") do
            form_example("Basic Checkboxes") do
              div(class: "flex flex-col space-y-4") do
                label(class: "cursor-pointer label") do
                  span(class: "label-text") { "Default checkbox" }
                  PhlexyDaisy::Checkbox
                end

                label(class: "cursor-pointer label") do
                  span(class: "label-text") { "Checked checkbox" }
                  PhlexyDaisy::Checkbox(checked: true)
                end

                label(class: "cursor-pointer label") do
                  span(class: "label-text") { "Disabled checkbox" }
                  PhlexyDaisy::Checkbox(disabled: true)
                end
              end
            end

            form_example("Checkbox Colors") do
              div(class: "flex flex-col space-y-4") do
                label(class: "cursor-pointer label") do
                  span(class: "label-text") { "Primary" }
                  PhlexyDaisy::Checkbox(color: "primary", checked: true)
                end

                label(class: "cursor-pointer label") do
                  span(class: "label-text") { "Secondary" }
                  PhlexyDaisy::Checkbox(color: "secondary", checked: true)
                end

                label(class: "cursor-pointer label") do
                  span(class: "label-text") { "Accent" }
                  PhlexyDaisy::Checkbox(color: "accent", checked: true)
                end

                label(class: "cursor-pointer label") do
                  span(class: "label-text") { "Success" }
                  PhlexyDaisy::Checkbox(color: "success", checked: true)
                end

                label(class: "cursor-pointer label") do
                  span(class: "label-text") { "Warning" }
                  PhlexyDaisy::Checkbox(color: "warning", checked: true)
                end

                label(class: "cursor-pointer label") do
                  span(class: "label-text") { "Error" }
                  PhlexyDaisy::Checkbox(color: "error", checked: true)
                end
              end
            end
          end
        end

        # Radio Buttons
        Components::CodeExample(title: "Radio Buttons") do
          div(class: "grid grid-cols-1 md:grid-cols-2 gap-8") do
            form_example("Basic Radio Group") do
              div(class: "flex flex-col space-y-4") do
                h4(class: "font-semibold") { "Choose your plan:" }

                label(class: "cursor-pointer label") do
                  span(class: "label-text") { "Free Plan" }
                  PhlexyDaisy::Radio(name: "plan", value: "free")
                end

                label(class: "cursor-pointer label") do
                  span(class: "label-text") { "Pro Plan" }
                  PhlexyDaisy::Radio(name: "plan", value: "pro", checked: true)
                end

                label(class: "cursor-pointer label") do
                  span(class: "label-text") { "Enterprise Plan" }
                  PhlexyDaisy::Radio(name: "plan", value: "enterprise")
                end
              end
            end

            form_example("Radio Colors") do
              div(class: "flex flex-col space-y-4") do
                h4(class: "font-semibold") { "Colored radios:" }

                label(class: "cursor-pointer label") do
                  span(class: "label-text") { "Primary" }
                  PhlexyDaisy::Radio(name: "color", color: "primary", checked: true)
                end

                label(class: "cursor-pointer label") do
                  span(class: "label-text") { "Secondary" }
                  PhlexyDaisy::Radio(name: "color", color: "secondary")
                end

                label(class: "cursor-pointer label") do
                  span(class: "label-text") { "Accent" }
                  PhlexyDaisy::Radio(name: "color", color: "accent")
                end
              end
            end
          end
        end

        # Toggle Switches
        Components::CodeExample(title: "Toggle Switches") do
          div(class: "grid grid-cols-1 md:grid-cols-2 gap-8") do
            form_example("Basic Toggles") do
              div(class: "flex flex-col space-y-4") do
                label(class: "cursor-pointer label") do
                  span(class: "label-text") { "Enable notifications" }
                  PhlexyDaisy::Toggle
                end

                label(class: "cursor-pointer label") do
                  span(class: "label-text") { "Auto-save (enabled)" }
                  PhlexyDaisy::Toggle(checked: true)
                end

                label(class: "cursor-pointer label") do
                  span(class: "label-text") { "Disabled toggle" }
                  PhlexyDaisy::Toggle(disabled: true)
                end
              end
            end

            form_example("Toggle Colors & Sizes") do
              div(class: "flex flex-col space-y-4") do
                label(class: "cursor-pointer label") do
                  span(class: "label-text") { "Primary (Small)" }
                  PhlexyDaisy::Toggle(color: "primary", size: "sm", checked: true)
                end

                label(class: "cursor-pointer label") do
                  span(class: "label-text") { "Success (Normal)" }
                  PhlexyDaisy::Toggle(color: "success", checked: true)
                end

                label(class: "cursor-pointer label") do
                  span(class: "label-text") { "Warning (Large)" }
                  PhlexyDaisy::Toggle(color: "warning", size: "lg", checked: true)
                end
              end
            end
          end
        end

        # Fieldset
        Components::CodeExample(title: "Fieldset") do
          div(class: "grid grid-cols-1 md:grid-cols-2 gap-8") do
            form_example("Basic Fieldset") do
              PhlexyDaisy::Fieldset() do |fieldset|
                fieldset.legend("Personal Information")

                div(class: "flex flex-col space-y-4") do
                  label(class: "form-control") do
                    div(class: "label") do
                      span(class: "label-text") { "First Name" }
                    end
                    PhlexyDaisy::Input(placeholder: "John")
                  end

                  label(class: "form-control") do
                    div(class: "label") do
                      span(class: "label-text") { "Last Name" }
                    end
                    PhlexyDaisy::Input(placeholder: "Doe")
                  end
                end

                fieldset.label_text("Please provide your full legal name")
              end
            end

            form_example("Fieldset with Form Controls") do
              PhlexyDaisy::Fieldset() do |fieldset|
                fieldset.legend("Account Preferences")

                div(class: "flex flex-col space-y-4") do
                  label(class: "cursor-pointer label") do
                    span(class: "label-text") { "Email notifications" }
                    PhlexyDaisy::Toggle(color: "primary")
                  end

                  label(class: "cursor-pointer label") do
                    span(class: "label-text") { "SMS notifications" }
                    PhlexyDaisy::Toggle(color: "secondary")
                  end

                  label(class: "cursor-pointer label") do
                    span(class: "label-text") { "Marketing emails" }
                    PhlexyDaisy::Checkbox(color: "accent")
                  end
                end

                fieldset.label_text("Configure how you want to receive notifications")
              end
            end
          end
        end

        # Form Control
        Components::CodeExample(title: "Form Control") do
          div(class: "grid grid-cols-1 md:grid-cols-2 gap-8") do
            form_example("Basic Form Control") do
              div(class: "flex flex-col space-y-4") do
                PhlexyDaisy::FormControl() do |fc|
                  fc.label_text { "Email Address" }
                  PhlexyDaisy::Input(type: "email", placeholder: "your@email.com")
                  fc.label_text_alt { "We'll never share your email" }
                end

                PhlexyDaisy::FormControl() do |fc|
                  fc.label_text { "Password" }
                  PhlexyDaisy::Input(type: "password", placeholder: "Enter password")
                  fc.label_text_alt { "Must be at least 8 characters" }
                end

                PhlexyDaisy::FormControl() do |fc|
                  fc.label_text { "Country" }
                  PhlexyDaisy::Select() do |select|
                    select.option(disabled: true, selected: true) { "Select country" }
                    select.option { "United States" }
                    select.option { "Canada" }
                    select.option { "United Kingdom" }
                  end
                end
              end
            end

            form_example("Form Control with Textarea") do
              div(class: "flex flex-col space-y-4") do
                PhlexyDaisy::FormControl() do |fc|
                  fc.label_text { "Message" }
                  PhlexyDaisy::Textarea(placeholder: "Type your message here...")
                  fc.label_text_alt { "Maximum 500 characters" }
                end

                PhlexyDaisy::FormControl() do |fc|
                  fc.label_text { "Bio" }
                  PhlexyDaisy::Textarea(variant: "bordered", placeholder: "Tell us about yourself")
                  fc.label_text_alt { "This will be visible on your profile" }
                end

                PhlexyDaisy::FormControl() do |fc|
                  fc.label_text { "Comments" }
                  PhlexyDaisy::Textarea(color: "primary", placeholder: "Your feedback")
                  fc.label_text_alt { "Optional field" }
                end
              end
            end
          end

          # Additional examples showing different use cases
          div(class: "mt-8") do
            form_example("Form Control with Checkboxes and Toggles") do
              div(class: "flex flex-col space-y-4") do
                PhlexyDaisy::FormControl() do |fc|
                  fc.label_text { "Notification Preferences" }

                  div(class: "flex flex-col space-y-2 mt-2") do
                    label(class: "cursor-pointer label justify-start gap-3") do
                      span(class: "label-text") { "Email notifications" }
                      PhlexyDaisy::Checkbox(color: "primary")
                    end

                    label(class: "cursor-pointer label justify-start gap-3") do
                      PhlexyDaisy::Checkbox(color: "secondary", checked: true)
                      span(class: "label-text") { "SMS notifications" }
                    end

                    label(class: "cursor-pointer label justify-start gap-3") do
                      PhlexyDaisy::Toggle(color: "accent", checked: true)
                      span(class: "label-text") { "Push notifications" }
                    end
                  end

                  fc.label_text_alt { "Choose how you want to be notified" }
                end

                PhlexyDaisy::FormControl() do |fc|
                  fc.label_text { "Account Type" }

                  div(class: "flex flex-col space-y-2 mt-2") do
                    label(class: "cursor-pointer label justify-start gap-3") do
                      PhlexyDaisy::Radio(name: "account", value: "personal", checked: true)
                      span(class: "label-text") { "Personal Account" }
                    end

                    label(class: "cursor-pointer label justify-start gap-3") do
                      PhlexyDaisy::Radio(name: "account", value: "business")
                      span(class: "label-text") { "Business Account" }
                    end
                  end

                  fc.label_text_alt { "This affects available features" }
                end
              end
            end
          end
        end

        # Complete Form Example
        Components::CodeExample(title: "Complete Form Example") do
          PhlexyDaisy::Card(class: "bg-base-100 shadow-xl max-w-2xl mx-auto") do |card|
            card.body do
              card.title { "User Registration" }

              form(class: "flex flex-col space-y-6") do
                # Personal Information
                PhlexyDaisy::Fieldset() do |fieldset|
                  fieldset.legend("Personal Information")

                  div(class: "grid grid-cols-1 md:grid-cols-2 gap-4") do
                    label(class: "form-control") do
                      div(class: "label") do
                        span(class: "label-text") { "First Name" }
                      end
                      PhlexyDaisy::Input(placeholder: "John", required: true)
                    end

                    label(class: "form-control") do
                      div(class: "label") do
                        span(class: "label-text") { "Last Name" }
                      end
                      PhlexyDaisy::Input(placeholder: "Doe", required: true)
                    end
                  end
                end

                # Contact Information
                label(class: "form-control") do
                  div(class: "label") do
                    span(class: "label-text") { "Email" }
                  end
                  PhlexyDaisy::Input(type: "email", placeholder: "john@example.com", required: true)
                end

                label(class: "form-control") do
                  div(class: "label") do
                    span(class: "label-text") { "Country" }
                  end
                  PhlexyDaisy::Select(required: true) do |select|
                    select.option(disabled: true, selected: true) { "Select your country" }
                    select.option { "United States" }
                    select.option { "Canada" }
                    select.option { "United Kingdom" }
                    select.option { "Australia" }
                    select.option { "Other" }
                  end
                end

                # Bio
                label(class: "form-control") do
                  div(class: "label") do
                    span(class: "label-text") { "Bio" }
                  end
                  PhlexyDaisy::Textarea(placeholder: "Tell us about yourself...")
                  div(class: "label") do
                    span(class: "label-text-alt") { "Optional" }
                  end
                end

                # Preferences
                PhlexyDaisy::Fieldset() do |fieldset|
                  fieldset.legend("Preferences")

                  div(class: "flex flex-col space-y-3") do
                    label(class: "cursor-pointer label") do
                      span(class: "label-text") { "Subscribe to newsletter" }
                      PhlexyDaisy::Checkbox(color: "primary")
                    end

                    label(class: "cursor-pointer label") do
                      span(class: "label-text") { "Enable email notifications" }
                      PhlexyDaisy::Toggle(color: "primary", checked: true)
                    end
                  end

                  fieldset.label_text("Configure your communication preferences")
                end

                # Account Type
                PhlexyDaisy::Fieldset() do |fieldset|
                  fieldset.legend("Account Type")

                  div(class: "flex flex-col space-y-3") do
                    label(class: "cursor-pointer label") do
                      span(class: "label-text") { "Personal" }
                      PhlexyDaisy::Radio(name: "account_type", value: "personal", checked: true)
                    end

                    label(class: "cursor-pointer label") do
                      span(class: "label-text") { "Business" }
                      PhlexyDaisy::Radio(name: "account_type", value: "business")
                    end
                  end

                  fieldset.label_text("Choose the type of account you want to create")
                end

                # Submit
                card.actions(class: "justify-end") do
                  PhlexyDaisy::Button(variant: "outline") { "Cancel" }
                  PhlexyDaisy::Button(color: "primary", type: "submit") { "Create Account" }
                end
              end
            end
          end
        end
      end
    end
  end

  private

  def header_section
    div(class: "mb-8") do
      h1(class: "text-4xl font-bold mb-4") { "Forms" }
      p(class: "text-lg text-base-content/70 mb-6") do
        "Input fields, checkboxes, radios, toggles, and other form controls with various styles and states."
      end

      PhlexyDaisy::Alert(color: "info", class: "mb-6") do
        div do
          strong { "Usage: " }
          code(class: "bg-base-200 px-2 py-1 rounded") { "PhlexyDaisy::Input(color: 'primary', placeholder: 'Text')" }
        end
      end
    end
  end

  def form_example(title, &block)
    PhlexyDaisy::Card(variant: "border", class: "bg-base-100") do |card|
      card.body(class: "p-6") do
        h3(class: "font-semibold mb-6") { title }
        yield
      end
    end
  end
end
