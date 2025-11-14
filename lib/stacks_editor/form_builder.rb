module StacksEditor
  module FormBuilder
    def stacks_editor_rich_textarea(method, options = {}, &block)
      @template.stacks_editor_rich_textarea(@object_name, method, objectify_options(options), &block)
    end

    alias_method :stacks_editor_rich_text_area, :stacks_editor_rich_textarea
  end
end

