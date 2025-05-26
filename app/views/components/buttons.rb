# frozen_string_literal: true

class Views::Components::Buttons < Views::Base
  include Components

  def initialize(current_path: nil)
    @current_path = current_path
  end

  def view_template
    render Views::Layouts::Components.new(title: "Buttons - DaisyUI Components", current_path: @current_path) do
      div(class: "container mx-auto flex flex-col gap-8 px-4") do
        # Header
        header_section

        # Basic Buttons
        Components::CodeExample(title: "Basic Buttons") do
          div(class: "flex flex-wrap gap-4") do
            PhlexyDaisy::Button { "Default" }
            PhlexyDaisy::Button(variant: "outline") { "Outline" }
            PhlexyDaisy::Button(variant: "ghost") { "Ghost" }
            PhlexyDaisy::Button(variant: "link") { "Link" }
          end
        end

        # Button Colors
        Components::CodeExample(title: "Button Colors") do
          div(class: "flex flex-wrap gap-4") do
            PhlexyDaisy::Button(color: "neutral") { "Neutral" }
            PhlexyDaisy::Button(color: "primary") { "Primary" }
            PhlexyDaisy::Button(color: "secondary") { "Secondary" }
            PhlexyDaisy::Button(color: "accent") { "Accent" }
            PhlexyDaisy::Button(color: "info") { "Info" }
            PhlexyDaisy::Button(color: "success") { "Success" }
            PhlexyDaisy::Button(color: "warning") { "Warning" }
            PhlexyDaisy::Button(color: "error") { "Error" }
          end
        end

        # Button Sizes
        Components::CodeExample(title: "Button Sizes") do
          div(class: "flex flex-wrap items-center gap-4") do
            PhlexyDaisy::Button(size: "xs") { "Extra Small" }
            PhlexyDaisy::Button(size: "sm") { "Small" }
            PhlexyDaisy::Button { "Normal" }
            PhlexyDaisy::Button(size: "lg") { "Large" }
            PhlexyDaisy::Button(size: "xl") { "Extra Large" }
          end
        end

        # Button Shapes
        Components::CodeExample(title: "Button Shapes") do
          div(class: "flex flex-wrap items-center gap-4") do
            PhlexyDaisy::Button(square: true) { "□" }
            PhlexyDaisy::Button(circle: true) { "○" }
            PhlexyDaisy::Button(wide: true) { "Wide Button" }
            PhlexyDaisy::Button(block: true) { "Block Button" }
          end
        end

        # Button States
        Components::CodeExample(title: "Button States") do
          div(class: "flex flex-wrap gap-4") do
            PhlexyDaisy::Button(active: true) { "Active" }
            PhlexyDaisy::Button(disabled: true) { "Disabled" }
            PhlexyDaisy::Button(color: "primary", active: true) { "Active Primary" }
            PhlexyDaisy::Button(color: "secondary", disabled: true) { "Disabled Secondary" }
          end
        end

        # Outline Variants
        Components::CodeExample(title: "Outline Variants") do
          div(class: "flex flex-wrap gap-4") do
            PhlexyDaisy::Button(variant: "outline", color: "primary") { "Primary Outline" }
            PhlexyDaisy::Button(variant: "outline", color: "secondary") { "Secondary Outline" }
            PhlexyDaisy::Button(variant: "outline", color: "accent") { "Accent Outline" }
            PhlexyDaisy::Button(variant: "outline", color: "success") { "Success Outline" }
            PhlexyDaisy::Button(variant: "outline", color: "warning") { "Warning Outline" }
            PhlexyDaisy::Button(variant: "outline", color: "error") { "Error Outline" }
          end
        end

        # Ghost Variants
        Components::CodeExample(title: "Ghost Variants") do
          div(class: "flex flex-wrap gap-4") do
            PhlexyDaisy::Button(variant: "ghost", color: "primary") { "Primary Ghost" }
            PhlexyDaisy::Button(variant: "ghost", color: "secondary") { "Secondary Ghost" }
            PhlexyDaisy::Button(variant: "ghost", color: "accent") { "Accent Ghost" }
            PhlexyDaisy::Button(variant: "ghost", color: "success") { "Success Ghost" }
            PhlexyDaisy::Button(variant: "ghost", color: "warning") { "Warning Ghost" }
            PhlexyDaisy::Button(variant: "ghost", color: "error") { "Error Ghost" }
          end
        end
      end
    end
  end

  private

  def header_section
    div(class: "mb-8") do
      h1(class: "text-4xl font-bold mb-4") { "Buttons" }
      p(class: "text-lg text-base-content/70 mb-6") do
        "Interactive button components with various styles, colors, sizes, and states."
      end

      PhlexyDaisy::Alert(color: "info", class: "mb-6") do
        div do
          strong { "Usage: " }
          code(class: "bg-base-200 px-2 py-1 rounded") { "PhlexyDaisy::Button(color: 'primary') { 'Click me' }" }
        end
      end
    end
  end
end
