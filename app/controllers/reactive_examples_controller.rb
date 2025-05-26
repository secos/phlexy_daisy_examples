class ReactiveExamplesController < ApplicationController
  layout false

  def index
    render Views::ReactiveExamples::Index.new(current_path: request.path)
  end

  def htmx
    render Views::ReactiveExamples::Htmx.new(current_path: request.path)
  end

  def turbo
    render Views::ReactiveExamples::Turbo.new(current_path: request.path)
  end

  def stimulus
    render Views::ReactiveExamples::Stimulus.new(current_path: request.path)
  end

  # API endpoints for HTMX examples
  def htmx_load_content
    sleep(1) # Simulate loading time
    render plain: "<p class='text-success'>Content loaded via HTMX! Time: #{Time.current.strftime('%H:%M:%S')}</p>"
  end

  def htmx_form_submit
    name = params[:name]
    email = params[:email]

    if name.present? && email.present?
      render plain: "<div class='alert alert-success'>Hello #{name}! We'll contact you at #{email}</div>"
    else
      render plain: "<div class='alert alert-error'>Please fill in all fields</div>"
    end
  end

  def htmx_search
    query = params[:q]
    results = [
      "Apple iPhone 15",
      "Samsung Galaxy S24",
      "Google Pixel 8",
      "OnePlus 12",
      "Xiaomi 14"
    ].select { |item| item.downcase.include?(query.to_s.downcase) }

    html = results.map { |result| "<li class='p-2 hover:bg-base-200'>#{result}</li>" }.join
    render plain: "<ul class='menu'>#{html}</ul>"
  end

  # API endpoints for Turbo examples
  def turbo_frame_content
    sleep(1) # Simulate loading time
    render Views::ReactiveExamples::TurboFrameContent.new
  end

  def turbo_stream_update
    @message = "Updated via Turbo Stream at #{Time.current.strftime('%H:%M:%S')}"
    render turbo_stream: turbo_stream.update("turbo-target", @message)
  end
end
