# frozen_string_literal: true

class Views::Components::Layout < Views::Base
  include Components

  def initialize(current_path: nil)
    @current_path = current_path
  end

  def view_template
    render Views::Layouts::Components.new(title: "Layout - DaisyUI Components", current_path: @current_path) do
      div(class: "container mx-auto flex flex-col gap-8 px-4") do
        # Header
        header_section

        # Drawer Examples
        Components::CodeExample(title: "Drawer") do
          # Basic Drawer Demo
          div(class: "border border-base-300 rounded-lg p-6") do
            h4(class: "font-semibold mb-4") { "Basic Drawer" }
            p(class: "text-base-content/70 mb-4") { "Click the button below to open a drawer sidebar within this demo area:" }

            # Basic Drawer - Contained within this section
            PhlexyDaisy::Drawer(id: "basic-drawer", class: "h-96 border border-base-300 rounded-lg overflow-hidden") do |drawer|
              drawer.toggle
              drawer.content(class: "flex flex-col items-center justify-center bg-base-200 h-full") do
                div(class: "text-center") do
                  h3(class: "text-xl font-semibold mb-4") { "Main Content Area" }
                  p(class: "text-base-content/70 mb-4") { "This is the main content. Click the button to open the drawer." }
                  PhlexyDaisy::Button(onclick: safe("document.getElementById('basic-drawer').checked = true"), color: "primary") { "Open Drawer" }
                end
              end

              drawer.side do
                drawer.overlay(onclick: safe("document.getElementById('basic-drawer').checked = false"))
                div(class: "menu bg-base-100 text-base-content h-full w-80 p-4 border-r border-base-300") do
                  h3(class: "text-lg font-semibold mb-4") { "Drawer Menu" }
                  ul do
                    li { a(class: "mb-2") { "🏠 Dashboard" } }
                    li { a(class: "mb-2") { "👥 Users" } }
                    li { a(class: "mb-2") { "📊 Analytics" } }
                    li { a(class: "mb-2") { "⚙️ Settings" } }
                  end
                  div(class: "mt-auto pt-4") do
                    PhlexyDaisy::Button(onclick: safe("document.getElementById('basic-drawer').checked = false"), variant: "outline", class: "w-full") { "Close" }
                  end
                end
              end
            end
          end
        end

        Components::CodeExample(title: "Drawer with Navigation") do
          # Drawer with Navigation
          div(class: "border border-base-300 rounded-lg p-6") do
            h4(class: "font-semibold mb-4") { "Drawer with Navigation" }
            p(class: "text-base-content/70 mb-4") { "A more complex drawer with navigation and user profile within this demo area:" }

            # Navigation Drawer - Contained within this section
            PhlexyDaisy::Drawer(id: "nav-drawer", class: "h-96 border border-base-300 rounded-lg overflow-hidden") do |drawer|
              drawer.toggle
              drawer.content(class: "flex flex-col bg-base-200 h-full") do
                # Mock Navbar
                div(class: "navbar bg-base-100 border-b border-base-300") do
                  div(class: "flex-none") do
                    PhlexyDaisy::Button(onclick: safe("document.getElementById('nav-drawer').checked = true"), variant: "ghost", square: true) { "☰" }
                  end
                  div(class: "flex-1") do
                    a(class: "btn btn-ghost text-xl") { "MyApp" }
                  end
                end

                # Main Content
                div(class: "flex-1 p-6 overflow-auto") do
                  h3(class: "text-xl font-semibold mb-4") { "Dashboard" }
                  div(class: "grid grid-cols-1 md:grid-cols-2 gap-4") do
                    PhlexyDaisy::Card(class: "bg-base-100 shadow") do |card|
                      card.body(class: "text-center") do
                        div(class: "text-2xl font-bold text-primary") { "1,234" }
                        div(class: "text-sm text-base-content/70") { "Total Users" }
                      end
                    end
                    PhlexyDaisy::Card(class: "bg-base-100 shadow") do |card|
                      card.body(class: "text-center") do
                        div(class: "text-2xl font-bold text-secondary") { "567" }
                        div(class: "text-sm text-base-content/70") { "Active Sessions" }
                      end
                    end
                  end
                end
              end

              drawer.side do
                drawer.overlay(onclick: safe("document.getElementById('nav-drawer').checked = false"))
                div(class: "menu bg-base-100 text-base-content h-full w-80 p-4 border-r border-base-300") do
                  div(class: "flex items-center gap-3 mb-6 pb-4 border-b border-base-300") do
                    PhlexyDaisy::Avatar(class: "w-10 h-10") do
                      div(class: "w-10 rounded-full bg-primary text-primary-content flex items-center justify-center") do
                        span(class: "text-sm font-semibold") { "JD" }
                      end
                    end
                    div do
                      div(class: "font-semibold") { "John Doe" }
                      div(class: "text-sm text-base-content/70") { "john@example.com" }
                    end
                  end

                  h3(class: "text-lg font-semibold mb-4") { "Navigation" }
                  ul(class: "flex-1") do
                    li { a(class: "mb-2") { "🏠 Dashboard" } }
                    li { a(class: "mb-2") { "👥 Users" } }
                    li { a(class: "mb-2") { "📊 Analytics" } }
                    li { a(class: "mb-2") { "📈 Reports" } }
                    li { a(class: "mb-2") { "⚙️ Settings" } }
                    li { a(class: "mb-2") { "❓ Help" } }
                  end

                  div(class: "mt-auto pt-4 border-t border-base-300") do
                    PhlexyDaisy::Button(onclick: safe("document.getElementById('nav-drawer').checked = false"), variant: "outline", class: "w-full") { "Close" }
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
      h1(class: "text-4xl font-bold mb-4") { "Layout Components" }
      p(class: "text-lg text-base-content/70 mb-6") do
        "Layout components including drawers, navigation, and structural elements for organizing your application's interface."
      end

      PhlexyDaisy::Alert(color: "info", class: "mb-6") do
        div do
          strong { "Usage: " }
          code(class: "bg-base-200 px-2 py-1 rounded") { "PhlexyDaisy::Drawer(id: 'my-drawer') { |drawer| ... }" }
        end
      end
    end
  end
end
