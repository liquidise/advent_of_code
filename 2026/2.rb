chars = File.read( 'inputs/2.txt' ).split( '' )

@idx = { 'r' => 0, 'o' => 1, 'y' => 2, 'g' => 3, 'b' => 4, 'v' => 5 }
@m = [
  [6, 1, 2, 3, 4, 5],
  [5, 6, 1, 2, 3, 4],
  [4, 5, 6, 1, 2, 3],
  [3, 4, 5, 6, 1, 2],
  [2, 3, 4, 5, 6, 1],
  [1, 2, 3, 4, 5, 6],
]

def calc_advance( chars )
  total = 0

  last_color = 'r'
  chars.each do |color|
    adv = @m[ @idx[last_color] ][ @idx[color] ]

    last_color = color
    total += adv
  end

  total
end


puts "Part 1: #{ calc_advance(chars) }"


# R's first, then reverse order
sort_order = { 'r' => 6, 'o' => 1, 'y' => 2, 'g' => 3, 'b' => 4, 'v' => 5 }
chars = chars.sort{ |a, b| sort_order[b] <=> sort_order[a] }


puts "Part 2: #{ calc_advance(chars) }"
