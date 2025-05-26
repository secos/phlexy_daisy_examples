# frozen_string_literal: true

class Views::Components::Index < Views::Base
  include Components

  def initialize(current_path: nil)
    @current_path = current_path
  end

  def view_template
    render Views::Layouts::Components.new(title: "DaisyUI Components - Phlex", current_path: @current_path) do
      div(class: "container mx-auto px-4 py-8") do
        # Header
        div(class: "text-center mb-12") do
          h1(class: "text-4xl font-bold mb-4") { "DaisyUI Components" }
          p(class: "text-lg text-base-content/70") { "A comprehensive collection of daisyUI components built with Phlex" }
        end

        # Navigation Grid
        div(class: "grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6") do
          component_category_card(
            title: "Buttons",
            description: "Interactive button components with various styles and states",
            href: "/components/buttons",
            icon: "🔘"
          )

          component_category_card(
            title: "Cards",
            description: "Flexible content containers with headers, bodies, and actions",
            href: "/components/cards",
            icon: "🃏"
          )

          component_category_card(
            title: "Forms",
            description: "Input fields, checkboxes, radios, and form controls",
            href: "/components/forms",
            icon: "📝"
          )

          component_category_card(
            title: "Navigation",
            description: "Menus, navbars, breadcrumbs, and navigation components",
            href: "/components/navigation",
            icon: "🧭"
          )

          component_category_card(
            title: "Feedback",
            description: "Alerts, modals, progress bars, and loading indicators",
            href: "/components/feedback",
            icon: "💬"
          )

          component_category_card(
            title: "Data Display",
            description: "Tables, badges, avatars, and data presentation components",
            href: "/components/data_display",
            icon: "📊"
          )

          component_category_card(
            title: "Layout",
            description: "Drawers, dividers, and layout organization components",
            href: "/components/layout",
            icon: "📐"
          )
        end

        # Footer
        div(class: "text-center mt-16 pt-8 border-t border-base-300") do
          p(class: "text-base-content/60") do
            plain "Built with "
            a(href: "https://phlex.fun", class: "link link-primary") { "Phlex" }
            plain " and "
            a(href: "https://daisyui.com", class: "link link-primary") { "daisyUI" }
          end
        end
      end
    end
  end

  private

  def component_category_card(title:, description:, href:, icon:)
    PhlexyDaisy::Card(variant: "border", class: "hover:shadow-lg transition-shadow") do |card|
      card.body do
        div(class: "flex items-start gap-4") do
          div(class: "text-3xl") { icon }
          div do
            card.title { title }
            p(class: "text-base-content/70 mb-4") { description }
            PhlexyDaisy::Button(color: "primary", size: "sm") do
              a(href: href, class: "no-underline") { "View Components" }
            end
          end
        end
      end
    end
  end
end
