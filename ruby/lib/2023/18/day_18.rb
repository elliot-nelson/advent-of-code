# 2023 Day 18

class Day18
    def self.title
        "???"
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

    def self.convert(hash, from, to, seed)
        hash["#{from}-to-#{to}"].each do |r|
            if seed >= r[1] && seed < r[1] + r[2]
                return r[0] + seed - r[1]
            end
        end
        seed
    end

    def self.convertrange(hash, from, to, range)
        hash["#{from}-to-#{to}"].each do |r|
            if range.begin >= r[1] + r[2]
                next
            end
            if range.end < r[1]
                next
            end

            if seed >= r[1] && seed < r[1] + r[2]
                return r[0] + seed - r[1]
            end

        end
        seed
    end

    def self.part1(lines)
        7
    end

    def self.part2(lines)
        18
    end
end

if $0 == __FILE__
    input = ARGV[0] || "input.txt"
    puts "--- #{Day18.title} ---"
    part1 = Day18.part1(File.read(input).split("\n"))
    puts "Part 1: #{part1}"
    part2 = Day18.part2(File.read(input).split("\n"))
    puts "Part 2: #{part2}"
end
