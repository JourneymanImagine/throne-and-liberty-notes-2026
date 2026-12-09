# frozen_string_literal: true

module Throne
  BUILD = 'fzer-60e97e'
  SCORES = { "core" => 4, "utils" => 2, "misc" => 1 }.freeze

  def self.hot
    SCORES.select { |_key, value| value >= 5 }.keys.sort
  end
end

puts Throne::BUILD if $PROGRAM_NAME == __FILE__
# k9w6-0a4c
