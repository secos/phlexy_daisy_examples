# frozen_string_literal: true

class Views::Components::Feedback < Views::Base
  include Components

  def initialize(current_path: nil)
    @current_path = current_path
  end

  def view_template
    render Views::Layouts::Components.new(title: "Feedback - DaisyUI Components", current_path: @current_path) do
      div(class: "container mx-auto flex flex-col gap-8 px-4") do
        # Header
        header_section

        # Alert Examples
        Components::CodeExample(title: "Alert") do
          div(class: "space-y-4") do
            # Basic Alerts
            div(class: "grid grid-cols-1 md:grid-cols-2 gap-4") do
              PhlexyDaisy::Alert(color: "info") do
                span { "ℹ️ Info alert - General information message" }
              end

              PhlexyDaisy::Alert(color: "success") do
                span { "✅ Success alert - Operation completed successfully" }
              end

              PhlexyDaisy::Alert(color: "warning") do
                span { "⚠️ Warning alert - Please review this action" }
              end

              PhlexyDaisy::Alert(color: "error") do
                span { "❌ Error alert - Something went wrong" }
              end
            end

            # Alert with Actions
            PhlexyDaisy::Alert(color: "warning", class: "mt-6") do
              div(class: "flex justify-between items-center w-full") do
                span { "Your session will expire in 5 minutes" }
                div(class: "flex gap-2") do
                  PhlexyDaisy::Button(size: "sm", variant: "outline") { "Dismiss" }
                  PhlexyDaisy::Button(size: "sm", color: "primary") { "Extend Session" }
                end
              end
            end
          end
        end

        # Modal Examples
        Components::CodeExample(title: "Modal") do
          div(class: "space-y-6") do
            # Basic Modal Triggers
            div(class: "flex flex-wrap gap-4") do
              PhlexyDaisy::Button(onclick: safe("basic_modal.showModal()"), color: "primary") { "Open Basic Modal" }
              PhlexyDaisy::Button(onclick: safe("form_modal.showModal()"), color: "secondary") { "Open Form Modal" }
              PhlexyDaisy::Button(onclick: safe("confirmation_modal.showModal()"), color: "warning") { "Open Confirmation" }
            end

            # Basic Modal
            PhlexyDaisy::Modal(id: "basic_modal") do |modal|
              modal.box do
                h3(class: "text-lg font-bold") { "Hello!" }
                p(class: "py-4") { "This is a basic modal dialog. Press ESC key or click the button below to close." }
                modal.action do
                  form(method: "dialog") do
                    PhlexyDaisy::Button { "Close" }
                  end
                end
              end
            end

            # Form Modal
            PhlexyDaisy::Modal(id: "form_modal") do |modal|
              modal.box do
                h3(class: "text-lg font-bold") { "Contact Form" }
                form(class: "py-4 space-y-4") do
                  PhlexyDaisy::Input(placeholder: "Your name", class: "w-full")
                  PhlexyDaisy::Input(type: "email", placeholder: "Your email", class: "w-full")
                  PhlexyDaisy::Textarea(placeholder: "Your message", class: "w-full")
                end
                modal.action do
                  form(method: "dialog") do
                    PhlexyDaisy::Button(variant: "outline") { "Cancel" }
                    PhlexyDaisy::Button(color: "primary") { "Submit" }
                  end
                end
              end
            end

            # Confirmation Modal
            PhlexyDaisy::Modal(id: "confirmation_modal") do |modal|
              modal.box do
                h3(class: "text-lg font-bold") { "Confirm Action" }
                p(class: "py-4") { "Are you sure you want to delete this item? This action cannot be undone." }
                modal.action do
                  form(method: "dialog") do
                    PhlexyDaisy::Button(variant: "outline") { "Cancel" }
                    PhlexyDaisy::Button(color: "error") { "Delete" }
                  end
                end
              end
            end
          end
        end

        # Progress Examples
        Components::CodeExample(title: "Progress") do
          div(class: "space-y-6") do
            # Basic Progress Bars
            div(class: "space-y-4") do
              h4(class: "font-semibold") { "Basic Progress Bars" }
              PhlexyDaisy::Progress(value: 0, max: 100, class: "w-full")
              PhlexyDaisy::Progress(value: 25, max: 100, class: "w-full")
              PhlexyDaisy::Progress(value: 50, max: 100, class: "w-full")
              PhlexyDaisy::Progress(value: 75, max: 100, class: "w-full")
              PhlexyDaisy::Progress(value: 100, max: 100, class: "w-full")
            end

            # Colored Progress Bars
            div(class: "space-y-4") do
              h4(class: "font-semibold") { "Colored Progress Bars" }
              PhlexyDaisy::Progress(value: 40, max: 100, color: "primary", class: "w-full")
              PhlexyDaisy::Progress(value: 60, max: 100, color: "secondary", class: "w-full")
              PhlexyDaisy::Progress(value: 80, max: 100, color: "accent", class: "w-full")
              PhlexyDaisy::Progress(value: 90, max: 100, color: "success", class: "w-full")
              PhlexyDaisy::Progress(value: 70, max: 100, color: "warning", class: "w-full")
              PhlexyDaisy::Progress(value: 30, max: 100, color: "error", class: "w-full")
            end

            # Progress with Labels
            div(class: "space-y-4") do
              h4(class: "font-semibold") { "Progress with Labels" }
              div(class: "space-y-2") do
                div(class: "flex justify-between text-sm") do
                  span { "File Upload" }
                  span { "65%" }
                end
                PhlexyDaisy::Progress(value: 65, max: 100, color: "primary", class: "w-full")
              end
              div(class: "space-y-2") do
                div(class: "flex justify-between text-sm") do
                  span { "Processing" }
                  span { "42%" }
                end
                PhlexyDaisy::Progress(value: 42, max: 100, color: "secondary", class: "w-full")
              end
            end
          end
        end

        # Loading Examples
        Components::CodeExample(title: "Loading") do
          div(class: "space-y-6") do
            # Basic Loading Spinners
            div do
              h4(class: "font-semibold mb-4") { "Loading Spinners" }
              div(class: "flex flex-wrap items-center gap-6") do
                PhlexyDaisy::Loading(style: "spinner")
                PhlexyDaisy::Loading(style: "dots")
                PhlexyDaisy::Loading(style: "ring")
                PhlexyDaisy::Loading(style: "ball")
                PhlexyDaisy::Loading(style: "bars")
                PhlexyDaisy::Loading(style: "infinity")
              end
            end

            # Loading Sizes
            div do
              h4(class: "font-semibold mb-4") { "Loading Sizes" }
              div(class: "flex flex-wrap items-center gap-6") do
                PhlexyDaisy::Loading(style: "spinner", size: "xs")
                PhlexyDaisy::Loading(style: "spinner", size: "sm")
                PhlexyDaisy::Loading(style: "spinner")
                PhlexyDaisy::Loading(style: "spinner", size: "lg")
                PhlexyDaisy::Loading(style: "spinner", size: "xl")
              end
            end

            # Loading in Context
            div do
              h4(class: "font-semibold mb-4") { "Loading in Context" }
              div(class: "grid grid-cols-1 md:grid-cols-2 gap-4") do
                # Loading Button
                PhlexyDaisy::Button(color: "primary", disabled: true) do
                  PhlexyDaisy::Loading(style: "spinner", size: "sm", class: "mr-2")
                  plain "Loading..."
                end

                # Loading Card
                PhlexyDaisy::Card(class: "bg-base-100 shadow-xl") do |card|
                  card.body(class: "text-center") do
                    PhlexyDaisy::Loading(style: "dots", size: "lg", class: "mb-4")
                    p { "Loading content..." }
                  end
                end
              end
            end
          end
        end

        # Complex Feedback Examples
        Components::CodeExample(title: "Complex Examples") do
          div(class: "space-y-8") do
            # Toast Notifications
            div do
              h4(class: "font-semibold mb-4") { "Toast Notifications" }
              div(class: "flex flex-wrap gap-4") do
                PhlexyDaisy::Button(onclick: safe("showToast('success')"), color: "success") { "Show Success Toast" }
                PhlexyDaisy::Button(onclick: safe("showToast('error')"), color: "error") { "Show Error Toast" }
                PhlexyDaisy::Button(onclick: safe("showToast('info')"), color: "info") { "Show Info Toast" }
              end

              # Toast Container (positioned fixed)
              div(id: "toast-container", class: "toast toast-top toast-end") do
                # Toasts will be dynamically added here
              end
            end

            # Multi-step Progress
            div do
              h4(class: "font-semibold mb-4") { "Multi-step Progress" }
              div(class: "space-y-4") do
                # Steps indicator
                ul(class: "steps w-full") do
                  li(class: "step step-primary") { "Personal Info" }
                  li(class: "step step-primary") { "Account Details" }
                  li(class: "step") { "Verification" }
                  li(class: "step") { "Complete" }
                end

                # Progress bar
                div(class: "space-y-2") do
                  div(class: "flex justify-between text-sm") do
                    span { "Step 2 of 4" }
                    span { "50%" }
                  end
                  PhlexyDaisy::Progress(value: 50, max: 100, color: "primary", class: "w-full")
                end
              end
            end

            # Status Dashboard
            div do
              h4(class: "font-semibold mb-4") { "Status Dashboard" }
              div(class: "grid grid-cols-1 md:grid-cols-3 gap-4") do
                # System Status
                PhlexyDaisy::Card(class: "bg-base-100 shadow-xl") do |card|
                  card.body do
                    div(class: "flex items-center justify-between") do
                      div do
                        card.title(class: "text-sm") { "System Status" }
                        div(class: "text-2xl font-bold text-success") { "Operational" }
                      end
                      div(class: "text-3xl text-success") { "✅" }
                    end
                  end
                end

                # Server Load
                PhlexyDaisy::Card(class: "bg-base-100 shadow-xl") do |card|
                  card.body do
                    card.title(class: "text-sm") { "Server Load" }
                    div(class: "space-y-2") do
                      div(class: "flex justify-between text-sm") do
                        span { "CPU Usage" }
                        span { "67%" }
                      end
                      PhlexyDaisy::Progress(value: 67, max: 100, color: "warning", class: "w-full")
                    end
                  end
                end

                # Active Users
                PhlexyDaisy::Card(class: "bg-base-100 shadow-xl") do |card|
                  card.body do
                    div(class: "flex items-center justify-between") do
                      div do
                        card.title(class: "text-sm") { "Active Users" }
                        div(class: "text-2xl font-bold") { "1,234" }
                      end
                      PhlexyDaisy::Loading(style: "dots", size: "sm")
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

  def header_section
    div(class: "mb-8") do
      h1(class: "text-4xl font-bold mb-4") { "Feedback Components" }
      p(class: "text-lg text-base-content/70 mb-6") do
        "Feedback components including alerts, modals, progress bars, and loading indicators to communicate system status and user actions."
      end

      PhlexyDaisy::Alert(color: "info", class: "mb-6") do
        div do
          strong { "Usage: " }
          code(class: "bg-base-200 px-2 py-1 rounded") { "PhlexyDaisy::Alert(color: 'success') { 'Success message' }" }
        end
      end
    end
  end
end
