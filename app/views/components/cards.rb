# frozen_string_literal: true

class Views::Components::Cards < Views::Base
  include Components

  def initialize(current_path: nil)
    @current_path = current_path
  end

  def view_template
    render Views::Layouts::Components.new(title: "Cards - DaisyUI Components", current_path: @current_path) do
      div(class: "container mx-auto flex flex-col gap-8 px-4") do
        # Header
        header_section

        # Basic Cards
        Components::CodeExample(title: "Basic Cards") do
          div(class: "grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6") do
            # Simple Card
            PhlexyDaisy::Card(class: "bg-base-100 shadow-xl") do |card|
              card.body do
                card.title { "Simple Card" }
                p { "This is a basic card with just a title and some content." }
                card.actions(class: "justify-end") do
                  PhlexyDaisy::Button(color: "primary") { "Action" }
                end
              end
            end

            # Card with Image
            PhlexyDaisy::Card(class: "bg-base-100 shadow-xl") do |card|
              card.figure do
                img(src: "https://picsum.photos/400/200", alt: "Card image", class: "w-full")
              end
              card.body do
                card.title { "Card with Image" }
                p { "This card includes an image at the top." }
                card.actions(class: "justify-end") do
                  PhlexyDaisy::Button(variant: "outline") { "View" }
                  PhlexyDaisy::Button(color: "primary") { "Buy" }
                end
              end
            end

            # Compact Card
            PhlexyDaisy::Card(size: "sm", class: "bg-base-100 shadow-xl") do |card|
              card.body do
                card.title { "Compact Card" }
                p { "A smaller card variant." }
              end
            end
          end
        end

        # Card Variants
        Components::CodeExample(title: "Card Variants") do
          div(class: "grid grid-cols-1 md:grid-cols-2 gap-6") do
            # Bordered Card
            PhlexyDaisy::Card(variant: "border", class: "bg-base-100") do |card|
              card.body do
                card.title { "Bordered Card" }
                p { "This card has a border instead of a shadow." }
                card.actions(class: "justify-end") do
                  PhlexyDaisy::Button(color: "primary") { "Action" }
                end
              end
            end

            # Side Card
            PhlexyDaisy::Card(side: true, class: "bg-base-100 shadow-xl") do |card|
              card.figure do
                img(src: "https://picsum.photos/200/200", alt: "Side image", class: "w-32 h-32 object-cover")
              end
              card.body do
                card.title { "Side Card" }
                p { "This card has a horizontal layout with the image on the side." }
                card.actions(class: "justify-end") do
                  PhlexyDaisy::Button(color: "primary") { "Action" }
                end
              end
            end
          end
        end

        # Image Full Cards
        Components::CodeExample(title: "Image Full Cards") do
          div(class: "grid grid-cols-1 md:grid-cols-2 gap-6") do
            PhlexyDaisy::Card(image_full: true, class: "bg-base-100 shadow-xl") do |card|
              card.figure do
                img(src: "https://picsum.photos/400/300", alt: "Background", class: "w-full h-64 object-cover")
              end
              card.body(class: "absolute bottom-0 left-0 right-0 bg-gradient-to-t from-black/80 to-transparent text-white") do
                card.title(class: "text-white") { "Image Full Card" }
                p { "Content overlays the image background." }
                card.actions(class: "justify-end") do
                  PhlexyDaisy::Button(color: "primary") { "Explore" }
                end
              end
            end

            PhlexyDaisy::Card(image_full: true, class: "bg-base-100 shadow-xl") do |card|
              card.figure do
                img(src: "https://picsum.photos/400/300?random=2", alt: "Background", class: "w-full h-64 object-cover")
              end
              card.body(class: "absolute top-0 left-0 right-0 bg-gradient-to-b from-black/80 to-transparent text-white") do
                card.title(class: "text-white") { "Top Overlay" }
                p { "Content can be positioned at the top too." }
              end
            end
          end
        end

        # Card Sizes
        Components::CodeExample(title: "Card Sizes") do
          div(class: "grid grid-cols-1 md:grid-cols-3 gap-6") do
            PhlexyDaisy::Card(size: "xs", class: "bg-base-100 shadow-xl") do |card|
              card.body do
                card.title { "Extra Small" }
                p { "XS card size." }
              end
            end

            PhlexyDaisy::Card(size: "sm", class: "bg-base-100 shadow-xl") do |card|
              card.body do
                card.title { "Small Card" }
                p { "Small card size with more content space." }
              end
            end

            PhlexyDaisy::Card(size: "lg", class: "bg-base-100 shadow-xl") do |card|
              card.body do
                card.title { "Large Card" }
                p { "Large card size with even more space for content and actions." }
                card.actions(class: "justify-end") do
                  PhlexyDaisy::Button(color: "primary") { "Action" }
                end
              end
            end
          end
        end

        # Complex Card Examples
        Components::CodeExample(title: "Complex Examples") do
          div(class: "grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6") do
            # Product Card
            PhlexyDaisy::Card(class: "bg-base-100 shadow-xl") do |card|
              card.figure do
                img(src: "https://picsum.photos/400/250?random=3", alt: "Product", class: "w-full h-48 object-cover")
              end
              card.body do
                card.title do
                  plain "Premium Headphones"
                  PhlexyDaisy::Badge(color: "secondary", class: "ml-2") { "New" }
                end
                p(class: "text-base-content/70") { "High-quality wireless headphones with noise cancellation." }
                div(class: "flex items-center gap-2 my-2") do
                  div(class: "text-2xl font-bold text-primary") { "$299" }
                  div(class: "text-sm line-through text-base-content/50") { "$399" }
                end
                card.actions(class: "justify-between") do
                  PhlexyDaisy::Button(variant: "ghost", size: "sm") { "♡ Wishlist" }
                  PhlexyDaisy::Button(color: "primary") { "Add to Cart" }
                end
              end
            end

            # Profile Card
            PhlexyDaisy::Card(class: "bg-base-100 shadow-xl") do |card|
              card.body(class: "text-center") do
                PhlexyDaisy::Avatar(class: "w-24 h-24 mx-auto mb-4") do
                  div(class: "w-24 rounded-full") do
                    img(src: "https://picsum.photos/150/150?random=4", alt: "Profile")
                  end
                end
                card.title { "Sarah Johnson" }
                p(class: "text-base-content/70") { "Senior Developer at TechCorp" }
                div(class: "flex justify-center gap-2 my-4") do
                  PhlexyDaisy::Badge(variant: "outline") { "React" }
                  PhlexyDaisy::Badge(variant: "outline") { "TypeScript" }
                  PhlexyDaisy::Badge(variant: "outline") { "Node.js" }
                end
                card.actions(class: "justify-center") do
                  PhlexyDaisy::Button(variant: "outline") { "Message" }
                  PhlexyDaisy::Button(color: "primary") { "Connect" }
                end
              end
            end

            # Stats Card
            PhlexyDaisy::Card(class: "bg-base-100 shadow-xl") do |card|
              card.body do
                card.title { "Monthly Stats" }
                div(class: "grid grid-cols-2 gap-4 my-4") do
                  div(class: "text-center") do
                    div(class: "text-2xl font-bold text-primary") { "1,234" }
                    div(class: "text-sm text-base-content/70") { "Views" }
                  end
                  div(class: "text-center") do
                    div(class: "text-2xl font-bold text-success") { "89%" }
                    div(class: "text-sm text-base-content/70") { "Uptime" }
                  end
                  div(class: "text-center") do
                    div(class: "text-2xl font-bold text-warning") { "456" }
                    div(class: "text-sm text-base-content/70") { "Users" }
                  end
                  div(class: "text-center") do
                    div(class: "text-2xl font-bold text-error") { "12" }
                    div(class: "text-sm text-base-content/70") { "Issues" }
                  end
                end
                card.actions(class: "justify-end") do
                  PhlexyDaisy::Button(variant: "outline", size: "sm") { "Details" }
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
      h1(class: "text-4xl font-bold mb-4") { "Cards" }
      p(class: "text-lg text-base-content/70 mb-6") do
        "Flexible content containers with headers, bodies, actions, and various layout options."
      end

      PhlexyDaisy::Alert(color: "info", class: "mb-6") do
        div do
          strong { "Usage: " }
          code(class: "bg-base-200 px-2 py-1 rounded") { "PhlexyDaisy::Card { |card| card.body { 'Content' } }" }
        end
      end
    end
  end
end
