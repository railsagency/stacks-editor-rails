import { StacksEditor } from "@stackoverflow/stacks-editor";
import "@stackoverflow/stacks-editor/dist/styles.css";
import "@stackoverflow/stacks";
import "@stackoverflow/stacks/dist/css/stacks.css";

// Initialize Stacks Editor on all stacks-editor elements
function initializeStacksEditors() {
  const editorElements = document.querySelectorAll("stacks-editor");
  
  editorElements.forEach((element) => {
    // Skip if already initialized
    if (element.dataset.stacksEditorInitialized === "true") {
      return;
    }

    // Get the hidden input that ActionText uses
    const inputName = element.getAttribute("name");
    const form = element.closest("form");
    const hiddenInput = form?.querySelector(`input[type='hidden'][name='${inputName}']`);

    if (!hiddenInput) {
      console.warn("Stacks Editor: Could not find associated hidden input for", inputName);
      return;
    }

    // Get initial content from the hidden input
    const initialContent = hiddenInput.value || "";

    try {
      // Initialize Stacks Editor directly on the element
      const editor = new StacksEditor(element, initialContent, {
        // Configure Stacks Editor options here
        // See: https://github.com/StackExchange/Stacks-Editor
      });

      // Sync editor content to hidden input when content changes
      element.addEventListener("input", () => {
        updateHiddenInput(editor, hiddenInput, element);
      });

      // Also listen to blur events to ensure content is saved
      element.addEventListener("blur", () => {
        updateHiddenInput(editor, hiddenInput, element);
      }, true);

      // Listen for paste events to handle content properly
      element.addEventListener("paste", () => {
        // Use setTimeout to ensure content is updated after paste
        setTimeout(() => {
          updateHiddenInput(editor, hiddenInput, element);
        }, 0);
      });

      // Mark as initialized
      element.dataset.stacksEditorInitialized = "true";
      
      // Store editor instance for later access
      element.stacksEditor = editor;
    } catch (error) {
      console.error("Stacks Editor: Failed to initialize editor", error);
    }
  });
}

function updateHiddenInput(editor, hiddenInput, editorElement) {
  try {
    // Get content from Stacks Editor
    // Stacks Editor stores content in the container's innerHTML
    // We need to extract the actual content from the editor's DOM structure
    let content = "";
    
    // Try multiple methods to get content
    if (editor && typeof editor.getContent === "function") {
      content = editor.getContent();
    } else if (editor && typeof editor.getMarkdown === "function") {
      // If Stacks Editor provides markdown output
      content = editor.getMarkdown();
    } else if (editorElement) {
      // Fallback: get HTML content from the element
      // Stacks Editor typically stores content in a contenteditable div
      const contentEditable = editorElement.querySelector("[contenteditable='true']");
      if (contentEditable) {
        content = contentEditable.innerHTML;
      } else {
        content = editorElement.innerHTML;
      }
    }

    // Update the hidden input
    hiddenInput.value = content;
    
    // Trigger change event for Rails form handling
    const event = new Event("change", { bubbles: true });
    hiddenInput.dispatchEvent(event);
  } catch (error) {
    console.error("Stacks Editor: Failed to update hidden input", error);
  }
}

// Initialize on page load
if (document.readyState === "loading") {
  document.addEventListener("DOMContentLoaded", initializeStacksEditors);
} else {
  initializeStacksEditors();
}

// Also initialize when Turbo navigates (for Turbo Rails apps)
document.addEventListener("turbo:load", initializeStacksEditors);
document.addEventListener("turbo:frame-load", initializeStacksEditors);

// Export for manual initialization if needed
export { initializeStacksEditors };

