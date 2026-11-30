# 2023 Day 04

class Day04
    def self.title
        "Scratchcards"
    end

    def self.frog(grid, xlist, ylist)
        ylist.each do |y|
            xlist.each do |x|
                c = (grid[y] || [])[x]
                if c && c != "." && !c.match(/\d/)
                    return true
                end
            end
        end

        false
    end

    def self.gears(grid, xlist, ylist)
        gears = []

        ylist.each do |y|
            xlist.each do |x|
                c = (grid[y] || [])[x]
                if c == '*'
                    gears << [x, y]
                end
            end
        end

        gears
    end

    def self.part1(lines)
        cards = lines.map { |line|
            m = line.match(/Card +(\d+): +(.+?) +\| +(.+)/)
            {
                "card" => m[1].to_i,
                "winners" => m[2].split(/ +/).map { |v| v.to_i },
                "inventory" => m[3].split(/ +/).map { |v| v.to_i }
            }
        }

        scores = cards.map { |card|
            values = card["inventory"].select { |value| card["winners"].include? value }
            values.length > 0 ? 2 ** (values.length - 1) : 0
        }

        scores.sum
    end

    def self.part2(lines)
        cards = lines.map { |line|
            m = line.match(/Card +(\d+): +(.+?) +\| +(.+)/)
            {
                "card" => m[1].to_i,
                "winners" => m[2].split(/ +/).map { |v| v.to_i },
                "inventory" => m[3].split(/ +/).map { |v| v.to_i },
                "count" => 1
            }
        }

        cards.each.with_index do |card, idx|
            values = card["inventory"].select { |value| card["winners"].include? value }
            if values.length > 0
                (1..values.length).each do |n|
                    cards[idx + n]["count"] += card["count"]
                end
            end
        end

        cards.map { |card| card["count"] }.sum
    end
end

if $0 == __FILE__
    input = ARGV[0] || "input.txt"
    puts "--- #{Day04.title} ---"
    part1 = Day04.part1(File.read(input).split("\n"))
    puts "Part 1: #{part1}"
    part2 = Day04.part2(File.read(input).split("\n"))
    puts "Part 2: #{part2}"
end
