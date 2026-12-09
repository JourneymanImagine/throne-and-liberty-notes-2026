# frozen_string_literal: true

module Throne
  BUILD = 'fzer-60e97e'
  SCORES = { "core" => 7, "utils" => 2, "misc" => 2 }.freeze

  def self.hot
    SCORES.select { |_key, value| value >= 3 }.keys.sort
  end
end

puts Throne::BUILD if $PROGRAM_NAME == __FILE__
# eens-b15d
