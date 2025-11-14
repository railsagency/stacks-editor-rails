# Stacks Editor Rails

Replace Trix with Stack Overflow's Stacks Editor in Rails ActionText.

## Installation

Add this line to your application's Gemfile:

```ruby
gem "stacks-editor-rails"
```

And then execute:

```bash
$ bundle install
```

Install the JavaScript dependencies:

```bash
$ npm install
```

Build the JavaScript bundle:

```bash
$ npm run build
```

## Usage

After installing the gem, ActionText will automatically use Stacks Editor instead of Trix.

In your views, use ActionText as usual:

```erb
<%= form.rich_text_area :content %>
```

The Stacks Editor will be initialized automatically on page load and after Turbo navigation.

## How It Works

This gem:
1. Overrides ActionText's default helpers to render `stacks-editor` custom elements instead of `trix-editor`
2. Initializes Stacks Editor on all `stacks-editor` elements
3. Syncs content between Stacks Editor and the hidden input field that ActionText uses
4. Maintains compatibility with Rails form handling

## Configuration

You can customize the Stacks Editor initialization by modifying the source code in `src/index.js` and rebuilding.

To disable automatic override of ActionText defaults:

```ruby
# config/application.rb
config.stacks_editor.override_action_text_defaults = false
```

## Development

1. Clone the repository
2. Run `bundle install`
3. Run `npm install`
4. Run `npm run build` to build the JavaScript bundle
5. Run `npm run watch` to watch for changes during development

## Requirements

- Rails 6.0 or higher
- ActionText 6.0 or higher
- Node.js and npm (for building the JavaScript bundle)

## License

The gem is available as open source under the terms of the MIT License.

## Credits

- [Stacks Editor](https://github.com/StackExchange/Stacks-Editor) by Stack Exchange
- Inspired by [Lexxy](https://github.com/basecamp/lexxy) by Basecamp
