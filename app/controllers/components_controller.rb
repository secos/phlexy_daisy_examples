class ComponentsController < ApplicationController
  layout false

  def index
    render Views::Components::Index.new(current_path: request.path)
  end

  def buttons
    render Views::Components::Buttons.new(current_path: request.path)
  end

  def cards
    render Views::Components::Cards.new(current_path: request.path)
  end

  def forms
    render Views::Components::Forms.new(current_path: request.path)
  end

  def navigation
    render Views::Components::Navigation.new(current_path: request.path)
  end

  def feedback
    render Views::Components::Feedback.new(current_path: request.path)
  end

  def data_display
    render Views::Components::DataDisplay.new(current_path: request.path)
  end

  def layout
    render Views::Components::Layout.new(current_path: request.path)
  end
end
