module StacksEditor
  module FormHelper
    def stacks_editor_rich_textarea(object_name, method, options = {}, &block)
      ActionView::Helpers::Tags::ActionText.new(object_name, method, self, options, &block).stacks_editor_render
    end

    alias_method :stacks_editor_rich_text_area, :stacks_editor_rich_textarea
  end
end

