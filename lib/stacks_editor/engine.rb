require_relative "rich_text_area_tag"
require_relative "form_helper"
require_relative "form_builder"
require_relative "action_text_tag"
require_relative "attachable"

module StacksEditor
  class Engine < ::Rails::Engine
    isolate_namespace StacksEditor

    config.stacks_editor = ActiveSupport::OrderedOptions.new
    config.stacks_editor.override_action_text_defaults = true

    initializer "stacks_editor.initialize" do |app|
      app.config.to_prepare do
        ActionText::TagHelper.prepend(StacksEditor::TagHelper)
        ActionView::Helpers::FormHelper.prepend(StacksEditor::FormHelper)
        ActionView::Helpers::FormBuilder.prepend(StacksEditor::FormBuilder)
        ActionView::Helpers::Tags::ActionText.prepend(StacksEditor::ActionTextTag)
        ActionText::Attachable.singleton_class.prepend(StacksEditor::Attachable)

        StacksEditor.override_action_text_defaults if app.config.stacks_editor.override_action_text_defaults
      end
    end

    initializer "stacks_editor.assets" do |app|
      app.config.assets.paths << root.join("app/assets/stylesheets")
      app.config.assets.paths << root.join("app/assets/javascript")
    end
  end
end
