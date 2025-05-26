# frozen_string_literal: true

class Views::Components::Navigation < Views::Base
  include Components

  def initialize(current_path: nil)
    @current_path = current_path
  end

  def view_template
    render Views::Layouts::Components.new(title: "Navigation - DaisyUI Components", current_path: @current_path) do
      div(class: "container mx-auto px-4 py-8") do
        # Header
        header_section

        # Navbar Examples
        section_wrapper("Navbar", "Top navigation bars with various layouts") do
          div(class: "space-y-6") do
            # Basic Navbar
            PhlexyDaisy::Navbar(class: "bg-base-100 shadow-lg rounded-lg") do |navbar|
              navbar.start do
                PhlexyDaisy::Button(variant: "ghost", class: "text-xl") { "daisyUI" }
              end
              navbar.center(class: "hidden lg:flex") do
                ul(class: "menu menu-horizontal px-1") do
                  li { a { "Home" } }
                  li { a { "About" } }
                  li { a { "Services" } }
                  li { a { "Contact" } }
                end
              end
              navbar.end do
                PhlexyDaisy::Button(color: "primary") { "Get Started" }
              end
            end

            # Navbar with Dropdown
            PhlexyDaisy::Navbar(class: "bg-base-100 shadow-lg rounded-lg") do |navbar|
              navbar.start do
                PhlexyDaisy::Button(variant: "ghost", class: "text-xl") { "Brand" }
              end
              navbar.center(class: "hidden lg:flex") do
                ul(class: "menu menu-horizontal px-1") do
                  li { a { "Home" } }
                  li do
                    details do
                      summary { "Products" }
                      ul(class: "menu dropdown-content bg-base-100 !rounded-t-none !rounded-b-lg shadow-lg p-2 mt-1 z-[1] w-52") do
                        li { a { "Web Design" } }
                        li { a { "Mobile Apps" } }
                        li { a { "Consulting" } }
                      end
                    end
                  end
                  li { a { "Pricing" } }
                  li { a { "Contact" } }
                end
              end
              navbar.end do
                PhlexyDaisy::Button(variant: "ghost") { "Login" }
                PhlexyDaisy::Button(color: "primary") { "Sign Up" }
              end
            end
          end
        end

        # Menu Examples
        section_wrapper("Menu", "Vertical and horizontal menu components") do
          div(class: "grid grid-cols-1 lg:grid-cols-2 gap-6") do
            # Vertical Menu
            div do
              h4(class: "font-semibold mb-4") { "Vertical Menu" }
              PhlexyDaisy::Menu(class: "bg-base-200 rounded-box w-56") do |menu|
                menu.item { a { "Dashboard" } }
                menu.item { a { "Analytics" } }
                menu.item do
                  details do
                    summary { "Products" }
                    ul do
                      li { a { "Submenu 1" } }
                      li { a { "Submenu 2" } }
                    end
                  end
                end
                menu.item { a { "Settings" } }
                menu.item(disabled: true) { a { "Disabled" } }
              end
            end

            # Horizontal Menu
            div do
              h4(class: "font-semibold mb-4") { "Horizontal Menu" }
              PhlexyDaisy::Menu(horizontal: true, class: "bg-base-200 rounded-box") do |menu|
                menu.item { a { "Home" } }
                menu.item { a { "About" } }
                menu.item { a { "Services" } }
                menu.item { a { "Contact" } }
              end
            end
          end
        end

        # Breadcrumbs Examples
        section_wrapper("Breadcrumbs", "Navigation breadcrumb trails") do
          div(class: "space-y-4") do
            # Basic Breadcrumbs
            PhlexyDaisy::Breadcrumbs() do |breadcrumbs|
              breadcrumbs.item { a { "Home" } }
              breadcrumbs.item { a { "Documents" } }
              breadcrumbs.item { "Add Document" }
            end

            # Breadcrumbs with Icons
            PhlexyDaisy::Breadcrumbs() do |breadcrumbs|
              breadcrumbs.item do
                a(class: "flex items-center gap-2") do
                  span { "🏠" }
                  span { "Home" }
                end
              end
              breadcrumbs.item do
                a(class: "flex items-center gap-2") do
                  span { "📁" }
                  span { "Projects" }
                end
              end
              breadcrumbs.item do
                span(class: "flex items-center gap-2") do
                  span { "📄" }
                  span { "Current Page" }
                end
              end
            end
          end
        end

        # Dropdown Examples
        section_wrapper("Dropdown", "Dropdown menus and selectors") do
          div(class: "grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6") do
            # Basic Dropdown
            div do
              h4(class: "font-semibold mb-4") { "Basic Dropdown" }
              PhlexyDaisy::Dropdown() do |dropdown|
                dropdown.trigger(tabindex: "0", role: "button", class: "btn m-1") { "Click" }
                dropdown.content(tabindex: "0", class: "dropdown-content menu bg-base-100 rounded-box z-[1] w-52 p-2 shadow") do
                  li { a { "Item 1" } }
                  li { a { "Item 2" } }
                end
              end
            end

            # Dropdown on Hover
            div do
              h4(class: "font-semibold mb-4") { "Hover Dropdown" }
              PhlexyDaisy::Dropdown(hover: true) do |dropdown|
                dropdown.trigger(tabindex: "0", role: "button", class: "btn m-1") { "Hover" }
                dropdown.content(tabindex: "0", class: "dropdown-content menu bg-base-100 rounded-box z-[1] w-52 p-2 shadow") do
                  li { a { "Item 1" } }
                  li { a { "Item 2" } }
                end
              end
            end

            # Dropdown with Dividers
            div do
              h4(class: "font-semibold mb-4") { "With Dividers" }
              PhlexyDaisy::Dropdown() do |dropdown|
                dropdown.trigger(tabindex: "0", role: "button", class: "btn m-1") { "Options" }
                dropdown.content(tabindex: "0", class: "dropdown-content menu bg-base-100 rounded-box z-[1] w-52 p-2 shadow") do
                  li { a { "Profile" } }
                  li { a { "Settings" } }
                  li { hr(class: "my-2") }
                  li { a { "Logout" } }
                end
              end
            end
          end
        end

        # Complex Navigation Examples
        section_wrapper("Complex Examples", "Real-world navigation patterns") do
          div(class: "space-y-8") do
            # App Navigation
            div do
              h4(class: "font-semibold mb-4") { "App Navigation with User Menu" }
              PhlexyDaisy::Navbar(class: "bg-base-100 shadow-lg rounded-lg") do |navbar|
                navbar.start do
                  PhlexyDaisy::Button(variant: "ghost", class: "text-xl") { "MyApp" }
                end
                navbar.center(class: "hidden lg:flex") do
                  ul(class: "menu menu-horizontal px-1") do
                    li { a(class: "font-medium") { "Dashboard" } }
                    li { a { "Projects" } }
                    li { a { "Team" } }
                    li { a { "Reports" } }
                  end
                end
                navbar.end do
                  div(class: "flex items-center gap-2") do
                    PhlexyDaisy::Button(variant: "ghost", circle: true) { "🔔" }
                    PhlexyDaisy::Dropdown(end_position: true) do |dropdown|
                      dropdown.trigger(tabindex: "0", role: "button", class: "btn btn-ghost btn-circle avatar") do
                        div(class: "w-10 rounded-full") do
                          img(src: "https://picsum.photos/80/80", alt: "User avatar")
                        end
                      end
                      dropdown.content(tabindex: "0", class: "dropdown-content menu bg-base-100 rounded-box z-[1] w-52 p-2 shadow") do
                        li do
                          a(class: "justify-between") do
                            plain "Profile"
                            PhlexyDaisy::Badge(color: "primary") { "New" }
                          end
                        end
                        li { a { "Settings" } }
                        li { a { "Logout" } }
                      end
                    end
                  end
                end
              end
            end

            # Sidebar Navigation
            div do
              h4(class: "font-semibold mb-4") { "Sidebar Navigation" }
              div(class: "flex bg-base-200 rounded-lg min-h-[300px]") do
                # Sidebar
                div(class: "w-64 bg-base-100 rounded-l-lg") do
                  PhlexyDaisy::Menu(class: "p-4 h-full") do |menu|
                    menu.title { "Navigation" }
                    menu.item { a(class: "active") { "🏠 Dashboard" } }
                    menu.item { a { "👥 Users" } }
                    menu.item { a { "📊 Analytics" } }
                    menu.item do
                      details(open: true) do
                        summary { "📁 Projects" }
                        ul do
                          li { a { "Active Projects" } }
                          li { a { "Completed" } }
                          li { a { "Archived" } }
                        end
                      end
                    end
                    menu.item { a { "⚙️ Settings" } }
                  end
                end
                # Content Area
                div(class: "flex-1 p-6") do
                  h3(class: "text-xl font-semibold mb-2") { "Main Content" }
                  p(class: "text-base-content/70") { "This is where your main content would go." }
                end
              end
            end
          end
        end

        # Code Examples
        code_examples_section
      end
    end
  end

  private

  def header_section
    div(class: "mb-8") do
      h1(class: "text-4xl font-bold mb-4") { "Navigation Components" }
      p(class: "text-lg text-base-content/70 mb-6") do
        "Navigation components including navbar, menu, breadcrumbs, and dropdown elements for building intuitive user interfaces."
      end

      PhlexyDaisy::Alert(color: "info", class: "mb-6") do
        div do
          strong { "Usage: " }
          code(class: "bg-base-200 px-2 py-1 rounded") { "PhlexyDaisy::Navbar { |navbar| navbar.start { 'Brand' } }" }
        end
      end
    end
  end

  def section_wrapper(title, description, &block)
    div(class: "mb-12") do
      h2(class: "text-2xl font-semibold mb-2") { title }
      p(class: "text-base-content/70 mb-6") { description }
      yield
    end
  end

  def code_examples_section
    section_wrapper("Code Examples", "How to use navigation components") do
      div(class: "space-y-4") do
        code_example(
          "Basic Navbar",
          <<~CODE
            PhlexyDaisy::Navbar do |navbar|
              navbar.start { "Brand" }
              navbar.center { "Menu Items" }
              navbar.end { "Actions" }
            end
          CODE
        )

        code_example(
          "Vertical Menu",
          <<~CODE
            PhlexyDaisy::Menu do |menu|
              menu.item { a { "Dashboard" } }
              menu.item { a { "Settings" } }
            end
          CODE
        )

        code_example(
          "Breadcrumbs",
          <<~CODE
            PhlexyDaisy::Breadcrumbs do |breadcrumbs|
              breadcrumbs.item { a { "Home" } }
              breadcrumbs.item { a { "Products" } }
              breadcrumbs.item { "Current Page" }
            end
          CODE
        )

        code_example(
          "Dropdown Menu",
          <<~CODE
            PhlexyDaisy::Dropdown do |dropdown|
              dropdown.trigger(class: "btn") { "Click" }
              dropdown.content(class: "menu bg-base-100 rounded-box shadow") do
                li { a { "Item 1" } }
                li { a { "Item 2" } }
              end
            end
          CODE
        )
      end
    end
  end

  def code_example(title, code)
    div(class: "border border-base-300 rounded-lg p-4") do
      h4(class: "font-semibold mb-2") { title }
      pre(class: "bg-base-200 p-3 rounded text-sm overflow-x-auto") do
        code { code.strip }
      end
    end
  end
end
