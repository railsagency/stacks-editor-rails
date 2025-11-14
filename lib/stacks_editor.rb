require "stacks_editor/version"
require "stacks_editor/engine"

module StacksEditor
  def self.override_action_text_defaults
    ActionText::TagHelper.module_eval do
      alias_method :rich_textarea_tag, :stacks_editor_rich_textarea_tag
      alias_method :rich_text_area_tag, :stacks_editor_rich_text_area_tag
    end

    ActionView::Helpers::FormHelper.module_eval do
      alias_method :rich_textarea, :stacks_editor_rich_textarea
      alias_method :rich_text_area, :stacks_editor_rich_text_area
    end

    ActionView::Helpers::FormBuilder.module_eval do
      alias_method :rich_textarea, :stacks_editor_rich_textarea
      alias_method :rich_text_area, :stacks_editor_rich_text_area
    end

    ActionView::Helpers::Tags::ActionText.module_eval do
      alias_method :render, :stacks_editor_render
    end
  end
end
