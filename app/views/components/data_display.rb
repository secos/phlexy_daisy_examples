# frozen_string_literal: true

class Views::Components::DataDisplay < Views::Base
  include Components

  def initialize(current_path: nil)
    @current_path = current_path
  end

  def view_template
    render Views::Layouts::Components.new(title: "Data Display - DaisyUI Components", current_path: @current_path) do
      div(class: "container mx-auto px-4 py-8") do
        # Header
        header_section

        # Table Examples
        section_wrapper("Table", "Data tables with various styles and features") do
          div(class: "space-y-8") do
            # Basic Table
            div do
              h4(class: "font-semibold mb-4") { "Basic Table" }
              PhlexyDaisy::Table(class: "w-full") do |table|
                table.head do
                  table.row do
                    table.header { "Name" }
                    table.header { "Job" }
                    table.header { "Company" }
                  end
                end
                table.body do
                  table.row do
                    table.cell { "Cy Ganderton" }
                    table.cell { "Quality Control Specialist" }
                    table.cell { "Littel, Schaden and Vandervort" }
                  end
                  table.row do
                    table.cell { "Hart Hagerty" }
                    table.cell { "Desktop Support Technician" }
                    table.cell { "Zemlak, Daniel and Leannon" }
                  end
                  table.row do
                    table.cell { "Brice Swyre" }
                    table.cell { "Tax Accountant" }
                    table.cell { "Carroll Group" }
                  end
                end
              end
            end

            # Zebra Table
            div do
              h4(class: "font-semibold mb-4") { "Zebra Striped Table" }
              PhlexyDaisy::Table(zebra: true, class: "w-full") do |table|
                table.head do
                  table.row do
                    table.header { "Product" }
                    table.header { "Price" }
                    table.header { "Status" }
                    table.header { "Actions" }
                  end
                end
                table.body do
                  table.row do
                    table.cell { "MacBook Pro" }
                    table.cell { "$2,499" }
                    table.cell { PhlexyDaisy::Badge(color: "success") { "In Stock" } }
                    table.cell do
                      PhlexyDaisy::Button(size: "sm", variant: "outline") { "Edit" }
                    end
                  end
                  table.row do
                    table.cell { "iPhone 15" }
                    table.cell { "$999" }
                    table.cell { PhlexyDaisy::Badge(color: "warning") { "Low Stock" } }
                    table.cell do
                      PhlexyDaisy::Button(size: "sm", variant: "outline") { "Edit" }
                    end
                  end
                  table.row do
                    table.cell { "iPad Air" }
                    table.cell { "$599" }
                    table.cell { PhlexyDaisy::Badge(color: "error") { "Out of Stock" } }
                    table.cell do
                      PhlexyDaisy::Button(size: "sm", variant: "outline") { "Edit" }
                    end
                  end
                end
              end
            end

            # Compact Table
            div do
              h4(class: "font-semibold mb-4") { "Compact Table" }
              PhlexyDaisy::Table(size: "xs", class: "w-full") do |table|
                table.head do
                  table.row do
                    table.header { "ID" }
                    table.header { "User" }
                    table.header { "Email" }
                    table.header { "Role" }
                  end
                end
                table.body do
                  table.row do
                    table.cell { "001" }
                    table.cell { "John Doe" }
                    table.cell { "john@example.com" }
                    table.cell { PhlexyDaisy::Badge(size: "sm") { "Admin" } }
                  end
                  table.row do
                    table.cell { "002" }
                    table.cell { "Jane Smith" }
                    table.cell { "jane@example.com" }
                    table.cell { PhlexyDaisy::Badge(size: "sm", color: "secondary") { "User" } }
                  end
                end
              end
            end
          end
        end

        # Badge Examples
        section_wrapper("Badge", "Status indicators and labels") do
          div(class: "space-y-6") do
            # Basic Badges
            div do
              h4(class: "font-semibold mb-4") { "Basic Badges" }
              div(class: "flex flex-wrap gap-2") do
                PhlexyDaisy::Badge { "Default" }
                PhlexyDaisy::Badge(color: "neutral") { "Neutral" }
                PhlexyDaisy::Badge(color: "primary") { "Primary" }
                PhlexyDaisy::Badge(color: "secondary") { "Secondary" }
                PhlexyDaisy::Badge(color: "accent") { "Accent" }
                PhlexyDaisy::Badge(color: "info") { "Info" }
                PhlexyDaisy::Badge(color: "success") { "Success" }
                PhlexyDaisy::Badge(color: "warning") { "Warning" }
                PhlexyDaisy::Badge(color: "error") { "Error" }
              end
            end

            # Badge Variants
            div do
              h4(class: "font-semibold mb-4") { "Badge Variants" }
              div(class: "space-y-4") do
                div(class: "flex flex-wrap gap-2") do
                  span(class: "text-sm font-medium") { "Outline:" }
                  PhlexyDaisy::Badge(variant: "outline") { "Default" }
                  PhlexyDaisy::Badge(variant: "outline", color: "primary") { "Primary" }
                  PhlexyDaisy::Badge(variant: "outline", color: "secondary") { "Secondary" }
                  PhlexyDaisy::Badge(variant: "outline", color: "accent") { "Accent" }
                end
              end
            end

            # Badge Sizes
            div do
              h4(class: "font-semibold mb-4") { "Badge Sizes" }
              div(class: "flex flex-wrap items-center gap-2") do
                PhlexyDaisy::Badge(size: "xs", color: "primary") { "XS" }
                PhlexyDaisy::Badge(size: "sm", color: "primary") { "SM" }
                PhlexyDaisy::Badge(color: "primary") { "MD" }
                PhlexyDaisy::Badge(size: "lg", color: "primary") { "LG" }
                PhlexyDaisy::Badge(size: "xl", color: "primary") { "XL" }
              end
            end

            # Badges in Context
            div do
              h4(class: "font-semibold mb-4") { "Badges in Context" }
              div(class: "space-y-4") do
                # With Text
                p do
                  plain "This is a paragraph with a "
                  PhlexyDaisy::Badge(color: "primary") { "badge" }
                  plain " inside it."
                end

                # With Button
                PhlexyDaisy::Button(color: "primary") do
                  plain "Inbox "
                  PhlexyDaisy::Badge(color: "secondary") { "99+" }
                end

                # Notification Badge
                div(class: "flex items-center gap-4") do
                  div(class: "relative") do
                    PhlexyDaisy::Button(variant: "ghost", circle: true) { "🔔" }
                    PhlexyDaisy::Badge(color: "error", size: "xs", class: "absolute -top-2 -right-2") { "3" }
                  end
                  span { "Notifications with badge indicator" }
                end
              end
            end
          end
        end

        # Avatar Examples
        section_wrapper("Avatar", "User profile pictures and placeholders") do
          div(class: "space-y-6") do
            # Basic Avatars
            div do
              h4(class: "font-semibold mb-4") { "Basic Avatars" }
              div(class: "flex flex-wrap items-center gap-4") do
                PhlexyDaisy::Avatar() do
                  div(class: "w-24 rounded-full") do
                    img(src: "https://picsum.photos/150/150?random=1", alt: "Avatar")
                  end
                end

                PhlexyDaisy::Avatar() do
                  div(class: "w-16 rounded-full") do
                    img(src: "https://picsum.photos/150/150?random=2", alt: "Avatar")
                  end
                end

                PhlexyDaisy::Avatar() do
                  div(class: "w-12 rounded-full") do
                    img(src: "https://picsum.photos/150/150?random=3", alt: "Avatar")
                  end
                end

                PhlexyDaisy::Avatar() do
                  div(class: "w-8 rounded-full") do
                    img(src: "https://picsum.photos/150/150?random=4", alt: "Avatar")
                  end
                end
              end
            end

            # Avatar with Status
            div do
              h4(class: "font-semibold mb-4") { "Avatar with Status" }
              div(class: "flex flex-wrap items-center gap-4") do
                PhlexyDaisy::Avatar(online: true) do
                  div(class: "w-24 rounded-full") do
                    img(src: "https://picsum.photos/150/150?random=5", alt: "Online user")
                  end
                end

                PhlexyDaisy::Avatar(offline: true) do
                  div(class: "w-24 rounded-full") do
                    img(src: "https://picsum.photos/150/150?random=6", alt: "Offline user")
                  end
                end
              end
            end

            # Avatar Placeholder
            div do
              h4(class: "font-semibold mb-4") { "Avatar Placeholders" }
              div(class: "flex flex-wrap items-center gap-4") do
                PhlexyDaisy::Avatar(placeholder: true) do
                  div(class: "bg-neutral text-neutral-content w-24 rounded-full") do
                    span(class: "text-3xl") { "JD" }
                  end
                end

                PhlexyDaisy::Avatar(placeholder: true) do
                  div(class: "bg-primary text-primary-content w-16 rounded-full") do
                    span(class: "text-xl") { "AS" }
                  end
                end

                PhlexyDaisy::Avatar(placeholder: true) do
                  div(class: "bg-secondary text-secondary-content w-12 rounded-full") do
                    span(class: "text-sm") { "MK" }
                  end
                end
              end
            end

            # Avatar Group
            div do
              h4(class: "font-semibold mb-4") { "Avatar Group" }
              div(class: "avatar-group -space-x-6 rtl:space-x-reverse") do
                PhlexyDaisy::Avatar() do
                  div(class: "w-12 rounded-full") do
                    img(src: "https://picsum.photos/150/150?random=7", alt: "User 1")
                  end
                end
                PhlexyDaisy::Avatar() do
                  div(class: "w-12 rounded-full") do
                    img(src: "https://picsum.photos/150/150?random=8", alt: "User 2")
                  end
                end
                PhlexyDaisy::Avatar() do
                  div(class: "w-12 rounded-full") do
                    img(src: "https://picsum.photos/150/150?random=9", alt: "User 3")
                  end
                end
                PhlexyDaisy::Avatar(placeholder: true) do
                  div(class: "bg-neutral text-neutral-content w-12 rounded-full") do
                    span { "+99" }
                  end
                end
              end
            end
          end
        end

        # Tabs Examples
        section_wrapper("Tabs", "Tabbed navigation and content") do
          div(class: "space-y-8") do
            # Basic Tabs
            div do
              h4(class: "font-semibold mb-4") { "Basic Tabs" }
              PhlexyDaisy::Tabs(class: "tabs-boxed") do |tabs|
                tabs.tab(active: true) { "Tab 1" }
                tabs.tab { "Tab 2" }
                tabs.tab { "Tab 3" }
              end
            end

            # Bordered Tabs
            div do
              h4(class: "font-semibold mb-4") { "Bordered Tabs" }
              PhlexyDaisy::Tabs(variant: "bordered") do |tabs|
                tabs.tab(active: true) { "Statistics" }
                tabs.tab { "Analytics" }
                tabs.tab { "Reports" }
                tabs.tab(disabled: true) { "Disabled" }
              end
            end

            # Lifted Tabs
            div do
              h4(class: "font-semibold mb-4") { "Lifted Tabs" }
              PhlexyDaisy::Tabs(variant: "lifted") do |tabs|
                tabs.tab(active: true) { "Dashboard" }
                tabs.tab { "Settings" }
                tabs.tab { "Profile" }
              end
            end

            # Tabs with Content
            div do
              h4(class: "font-semibold mb-4") { "Tabs with Content" }
              div(class: "space-y-4") do
                PhlexyDaisy::Tabs(variant: "bordered") do |tabs|
                  tabs.tab(active: true) { "Overview" }
                  tabs.tab { "Details" }
                  tabs.tab { "History" }
                end

                # Tab Content
                div(class: "border border-base-300 rounded-lg p-6") do
                  h5(class: "text-lg font-semibold mb-2") { "Overview Content" }
                  p(class: "text-base-content/70") do
                    "This is the content for the Overview tab. You can put any content here including text, images, forms, or other components."
                  end
                  div(class: "grid grid-cols-1 md:grid-cols-3 gap-4 mt-4") do
                    PhlexyDaisy::Card(class: "bg-base-100 shadow") do |card|
                      card.body(class: "text-center") do
                        div(class: "text-2xl font-bold text-primary") { "1,234" }
                        div(class: "text-sm text-base-content/70") { "Total Users" }
                      end
                    end
                    PhlexyDaisy::Card(class: "bg-base-100 shadow") do |card|
                      card.body(class: "text-center") do
                        div(class: "text-2xl font-bold text-success") { "89%" }
                        div(class: "text-sm text-base-content/70") { "Success Rate" }
                      end
                    end
                    PhlexyDaisy::Card(class: "bg-base-100 shadow") do |card|
                      card.body(class: "text-center") do
                        div(class: "text-2xl font-bold text-warning") { "42" }
                        div(class: "text-sm text-base-content/70") { "Pending" }
                      end
                    end
                  end
                end
              end
            end
          end
        end

        # Complex Data Display Examples
        section_wrapper("Complex Examples", "Real-world data display patterns") do
          div(class: "space-y-8") do
            # User Management Table
            div do
              h4(class: "font-semibold mb-4") { "User Management Table" }
              PhlexyDaisy::Table(zebra: true, class: "w-full") do |table|
                table.head do
                  table.row do
                    table.header { "User" }
                    table.header { "Role" }
                    table.header { "Status" }
                    table.header { "Last Active" }
                    table.header { "Actions" }
                  end
                end
                table.body do
                  table.row do
                    table.cell do
                      div(class: "flex items-center gap-3") do
                        PhlexyDaisy::Avatar() do
                          div(class: "w-12 h-12 rounded-full") do
                            img(src: "https://picsum.photos/150/150?random=10", alt: "User")
                          end
                        end
                        div do
                          div(class: "font-bold") { "Sarah Johnson" }
                          div(class: "text-sm opacity-50") { "sarah@company.com" }
                        end
                      end
                    end
                    table.cell { PhlexyDaisy::Badge(color: "primary") { "Admin" } }
                    table.cell { PhlexyDaisy::Badge(color: "success") { "Active" } }
                    table.cell { "2 hours ago" }
                    table.cell do
                      PhlexyDaisy::Button(size: "sm", variant: "ghost") { "Edit" }
                    end
                  end
                  table.row do
                    table.cell do
                      div(class: "flex items-center gap-3") do
                        PhlexyDaisy::Avatar() do
                          div(class: "w-12 h-12 rounded-full") do
                            img(src: "https://picsum.photos/150/150?random=11", alt: "User")
                          end
                        end
                        div do
                          div(class: "font-bold") { "Mike Chen" }
                          div(class: "text-sm opacity-50") { "mike@company.com" }
                        end
                      end
                    end
                    table.cell { PhlexyDaisy::Badge(color: "secondary") { "Editor" } }
                    table.cell { PhlexyDaisy::Badge(color: "warning") { "Away" } }
                    table.cell { "1 day ago" }
                    table.cell do
                      PhlexyDaisy::Button(size: "sm", variant: "ghost") { "Edit" }
                    end
                  end
                end
              end
            end

            # Analytics Dashboard
            div do
              h4(class: "font-semibold mb-4") { "Analytics Dashboard" }
              PhlexyDaisy::Tabs(variant: "lifted") do |tabs|
                tabs.tab(active: true) { "📊 Analytics" }
                tabs.tab { "👥 Users" }
                tabs.tab { "💰 Revenue" }
              end

              div(class: "border border-base-300 rounded-b-lg p-6") do
                div(class: "grid grid-cols-1 md:grid-cols-4 gap-4 mb-6") do
                  PhlexyDaisy::Card(class: "bg-base-100 shadow") do |card|
                    card.body do
                      div(class: "flex items-center justify-between") do
                        div do
                          card.title(class: "text-sm") { "Page Views" }
                          div(class: "text-2xl font-bold") { "24,567" }
                        end
                        PhlexyDaisy::Badge(color: "success") { "+12%" }
                      end
                    end
                  end
                  PhlexyDaisy::Card(class: "bg-base-100 shadow") do |card|
                    card.body do
                      div(class: "flex items-center justify-between") do
                        div do
                          card.title(class: "text-sm") { "Unique Visitors" }
                          div(class: "text-2xl font-bold") { "8,432" }
                        end
                        PhlexyDaisy::Badge(color: "error") { "-3%" }
                      end
                    end
                  end
                  PhlexyDaisy::Card(class: "bg-base-100 shadow") do |card|
                    card.body do
                      div(class: "flex items-center justify-between") do
                        div do
                          card.title(class: "text-sm") { "Bounce Rate" }
                          div(class: "text-2xl font-bold") { "34.2%" }
                        end
                        PhlexyDaisy::Badge(color: "warning") { "+1%" }
                      end
                    end
                  end
                  PhlexyDaisy::Card(class: "bg-base-100 shadow") do |card|
                    card.body do
                      div(class: "flex items-center justify-between") do
                        div do
                          card.title(class: "text-sm") { "Avg. Session" }
                          div(class: "text-2xl font-bold") { "2m 34s" }
                        end
                        PhlexyDaisy::Badge(color: "info") { "0%" }
                      end
                    end
                  end
                end

                # Recent Activity Table
                h5(class: "text-lg font-semibold mb-4") { "Recent Activity" }
                PhlexyDaisy::Table(size: "sm", class: "w-full") do |table|
                  table.head do
                    table.row do
                      table.header { "Event" }
                      table.header { "User" }
                      table.header { "Time" }
                      table.header { "Status" }
                    end
                  end
                  table.body do
                    table.row do
                      table.cell { "User Login" }
                      table.cell { "john@example.com" }
                      table.cell { "2 min ago" }
                      table.cell { PhlexyDaisy::Badge(color: "success", size: "sm") { "Success" } }
                    end
                    table.row do
                      table.cell { "File Upload" }
                      table.cell { "jane@example.com" }
                      table.cell { "5 min ago" }
                      table.cell { PhlexyDaisy::Badge(color: "info", size: "sm") { "Processing" } }
                    end
                    table.row do
                      table.cell { "Password Reset" }
                      table.cell { "bob@example.com" }
                      table.cell { "10 min ago" }
                      table.cell { PhlexyDaisy::Badge(color: "warning", size: "sm") { "Pending" } }
                    end
                  end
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
      h1(class: "text-4xl font-bold mb-4") { "Data Display Components" }
      p(class: "text-lg text-base-content/70 mb-6") do
        "Data display components including tables, badges, avatars, and tabs for presenting information in an organized and visually appealing way."
      end

      PhlexyDaisy::Alert(color: "info", class: "mb-6") do
        div do
          strong { "Usage: " }
          code(class: "bg-base-200 px-2 py-1 rounded") { "PhlexyDaisy::Table { |table| table.head { ... } }" }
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
    section_wrapper("Code Examples", "How to use data display components") do
      div(class: "space-y-4") do
        code_example(
          "Basic Table",
          <<~CODE
            PhlexyDaisy::Table do |table|
              table.head do
                table.row do
                  table.header { "Name" }
                  table.header { "Email" }
                end
              end
              table.body do
                table.row do
                  table.cell { "John Doe" }
                  table.cell { "john@example.com" }
                end
              end
            end
          CODE
        )

        code_example(
          "Badge with Color",
          <<~CODE
            PhlexyDaisy::Badge(color: 'success') { "Active" }
            PhlexyDaisy::Badge(variant: 'outline', color: 'primary') { "New" }
          CODE
        )

        code_example(
          "Avatar with Image",
          <<~CODE
            PhlexyDaisy::Avatar() do
              div(class: "w-24 rounded-full") do
                img(src: "avatar.jpg", alt: "User")
              end
            end
          CODE
        )

        code_example(
          "Tabs Navigation",
          <<~CODE
            PhlexyDaisy::Tabs(variant: 'bordered') do |tabs|
              tabs.tab(active: true) { "Tab 1" }
              tabs.tab { "Tab 2" }
              tabs.tab { "Tab 3" }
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
