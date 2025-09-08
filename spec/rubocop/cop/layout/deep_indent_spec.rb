# frozen_string_literal: true

RSpec.describe RuboCop::Cop::Layout::DeepIndent, :config do
  let(:config) { RuboCop::Config.new }

  it 'registers an offense for bad indent calls' do
    expect_offense(<<~RUBY)
      bad_method_call aaa, bbb,
                      ccc, ddd
                      ^^^^^^^^ Layout/DeepIndent: Deep indent detected
    RUBY
  end

  it 'registers an offense for bad indent if-statement assigns' do
    expect_offense(<<~RUBY)
      lvar = if cond
               aaa + bbb
               ^^^^^^^^^ Layout/DeepIndent: Deep indent detected
             else
               ccc + ddd
             end
    RUBY
  end

  it 'registers an offense for bad indent hash literals' do
    expect_offense(<<~RUBY)
      x = { w: 1, x: 2,
            y: 3, z: 4 }
            ^^^^^^^^^^^^ Layout/DeepIndent: Deep indent detected
    RUBY
  end

  it 'registers an offense for bad indent comment' do
    expect_offense(<<~RUBY)
        lvar = tap do
                 # comment
                 ^^^^^^^^^ Layout/DeepIndent: Deep indent detected
               end
    RUBY
  end


  it 'does not register an offense when using good styles' do
    expect_no_offenses(<<~RUBY)
      lvar = good_method_call(aaa, bbb)

      lvar = good_method_call(
        aaa, bbb
      )

      lvar =
        good_method_call(aaa, bbb)

        lvar = (
        good_method_call(aaa, bbb)
      )

      lvar = ("
          deep indent allowed in strings
            \#{aaa}
      ")

      class A
        def f
          return if cond

          foo bar
        end
      end
    RUBY
  end
end
