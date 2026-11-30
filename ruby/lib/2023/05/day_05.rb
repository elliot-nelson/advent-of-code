# 2023 Day 05

class Day05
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
        seeds = lines[0].split(/ +/)[1..-1].map { |v| v.to_i }
        section = ''
        hash = {}

        lines[1..-1].each do |line|
            if line.length == 0
                next
            elsif line.match(/(.+) map:/)
                section = Regexp.last_match(1)
            else
                hash[section] ||= []
                hash[section] << line.split(/ +/).map { |v| v.to_i }
            end
        end

        locations = seeds.map { |seed|
            value = seed
            value = convert(hash, "seed", "soil", value)
            value = convert(hash, "soil", "fertilizer", value)
            value = convert(hash, "fertilizer", "water", value)
            value = convert(hash, "water", "light", value)
            value = convert(hash, "light", "temperature", value)
            value = convert(hash, "temperature", "humidity", value)
            value = convert(hash, "humidity", "location", value)
            value
        }

        puts seeds
        puts "---"
        puts locations

        locations.min
    end

    def self.part2(lines)
        seeds = lines[0].split(/ +/)[1..-1].map { |v| v.to_i }
        section = ''
        hash = {}

        lines[1..-1].each do |line|
            if line.length == 0
                next
            elsif line.match(/(.+) map:/)
                section = Regexp.last_match(1)
            else
                hash[section] ||= []
                hash[section] << line.split(/ +/).map { |v| v.to_i }
            end
        end

        ranges = seeds.each_slice(2).map { |x, y| x..x+y }



        puts ranges
    end
end

if $0 == __FILE__
    input = ARGV[0] || "input.txt"
    puts "--- #{Day05.title} ---"
    part1 = Day05.part1(File.read(input).split("\n"))
    puts "Part 1: #{part1}"
    part2 = Day05.part2(File.read(input).split("\n"))
    puts "Part 2: #{part2}"
end
