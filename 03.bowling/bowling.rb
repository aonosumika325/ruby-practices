#!/usr/bin/env ruby
# frozen_string_literal: true

score = ARGV[0]
scores = score.split(',')

shots = scores.map { |s| s == 'X' ? 10 : s.to_i }

def strike?(shots, index)
  shots[index] == 10
end

def spare?(shots, index)
  # ストライクではなく、2投の合計が10となるときスペア
  !strike?(shots, index) && (shots[index] + shots[index + 1] == 10)
end

REGULAR_FRAME_COUNT = 9
point = 0
current_shot = 0

# 9フレーム目までのスコア計算
REGULAR_FRAME_COUNT.times do
  if strike?(shots, current_shot)
    point += 10 + shots[current_shot + 1] + shots[current_shot + 2]
    current_shot += 1
  elsif spare?(shots, current_shot)
    point += 10 + shots[current_shot + 2]
    current_shot += 2
  else
    point += shots[current_shot] + shots[current_shot + 1]
    current_shot += 2
  end
end

# 10フレーム目のスコア計算
point += shots[current_shot..].sum

puts point
