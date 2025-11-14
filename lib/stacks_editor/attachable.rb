module StacksEditor
  module Attachable
    def from_node(node)
      attachable = super

      # Add custom attachable handling here if needed
      # For now, we'll just pass through to the default behavior
      attachable
    end
  end
end

