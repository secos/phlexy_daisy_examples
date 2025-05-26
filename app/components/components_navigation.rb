# frozen_string_literal: true

class Components::ComponentsNavigation < Components::Base
  def initialize(current_path: nil)
    @current_path = current_path
  end

  def view_template
    aside(class: "w-64 min-h-screen bg-base-200 border-r border-base-300") do
      div(class: "p-6") do
        # Header
        div(class: "mb-8") do
          h2(class: "text-xl font-bold mb-2") { "DaisyUI Components" }
          p(class: "text-sm text-base-content/70") { "Interactive examples and documentation" }
        end

        # Navigation Menu
        nav do
          ul(class: "menu menu-vertical w-full space-y-1") do
            nav_item("Overview", "/components", "home")

            nav_category("Components") do
              nav_item("Buttons", "/components/buttons", "button")
              nav_item("Forms", "/components/forms", "form")
              nav_item("Cards", "/components/cards", "card")
              nav_item("Data Display", "/components/data_display", "table")
              nav_item("Feedback", "/components/feedback", "alert")
              nav_item("Layout", "/components/layout", "layout")
              nav_item("Navigation", "/components/navigation", "nav")
            end

            nav_category("Reactive Examples") do
              nav_item("Overview", "/reactive", "reactive")
              nav_item("HTMX", "/reactive/htmx", "htmx")
              nav_item("Turbo", "/reactive/turbo", "turbo")
              nav_item("Stimulus", "/reactive/stimulus", "stimulus")
            end
          end
        end
      end
    end
  end

  private

  def nav_category(title, &block)
    li(class: "mb-2") do
      div(class: "text-xs font-semibold text-base-content/50 uppercase tracking-wider mb-2 px-3") { title }
      ul(class: "space-y-1", &block)
    end
  end

  def nav_item(title, href, icon = nil)
    li do
      a(
        href: href,
        class: nav_item_classes(href)
      ) do
        if icon
          span(class: "w-4 h-4 mr-2") { "#{icon_for(icon)}" }
        end
        span { title }
      end
    end
  end

  def nav_item_classes(href)
    base_classes = "flex items-center px-3 py-2 rounded-lg text-sm font-medium transition-colors"

    if current_page?(href)
      "#{base_classes} bg-primary text-primary-content"
    else
      "#{base_classes} text-base-content/70 hover:bg-base-300 hover:text-base-content"
    end
  end

  def current_page?(href)
    return false unless @current_path

    if href == "/components"
      @current_path == href
    elsif href == "/reactive"
      @current_path == href
    else
      @current_path.start_with?(href)
    end
  end

  def icon_for(icon)
    case icon
    when "home" then "🏠"
    when "button" then "🔘"
    when "form" then "📝"
    when "card" then "🃏"
    when "table" then "📊"
    when "nav" then "🧭"
    when "alert" then "⚠️"
    when "layout" then "📐"
    when "reactive" then "⚡"
    when "htmx" then "🔄"
    when "turbo" then "🚀"
    when "stimulus" then "🎯"
    else "•"
    end
  end
end
