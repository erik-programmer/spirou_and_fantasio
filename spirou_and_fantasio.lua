local binser = require("binser")
local spirou_fantasio_books = binser.readFile("spirou_and_fantasio.dat")[1]
--[[
local spirou_fantasio_books = {
    { number = 0,  name = "Am anderen Ende Angst",              read = false, year = 1960 },
    { number = 1,  name = "Der Zauberer von Rummelsdorf",       read = true,  year = 1951, rating = 3 },
    { number = 2,  name = "Eine aufregende Erbschaft",          read = false, year = 1952 }
}
]]
local function print_read_books(books)
    for index, book in ipairs(books) do
        if book.read == true then
            io.write(book.number, ". ", book.name, " ", "(", book.year, ") ")
            for i = 1, book.rating do
                io.write("*")
            end
            print()
        end
    end
end

local function print_unread_books(books)
    for index, book in ipairs(books) do
        if book.read == false then
            io.write(book.number, ". ", book.name, " ", "(", book.year, ") ")
            print()
        end
    end
end

local function search_by_name(books)
    print("Enter book name")
    local name = io.read()
    name = string.lower(name)
    for index, book in ipairs(books) do
        local ln = string.lower(book.name)
        if string.find(ln, name) ~= nil then
            io.write(book.number, ". ", book.name, " ", "(", book.year, ") ")
            if book.rating ~= nil then
                for i = 1, book.rating do
                    io.write("*")
                end
            end
            print()
        end
    end
end

local function leaderboard(books)
    local result = {}
    for index, book in ipairs(books) do
        if book.rating ~= nil then
            table.insert(result, book)
        end
    end
    table.sort(result, function(e1, e2)
        if e1.rating == e2.rating then
            return e1.number < e2.number
        end
        return e2.rating < e1.rating
    end)
    for index, value in ipairs(result) do
        io.write(value.number, ". ", value.name, " ", "(", value.year, ") ")
        for i = 1, value.rating do
            io.write("*")
        end
        print()
    end
end


local function mark_as_read(books)
    print("Enter book number")
    local number = io.read("*n")
    io.read("*l")
    for index, book in ipairs(books) do
        if number == book.number then
            print("Enter rating")
            local rating2 = io.read("*n")
            io.read("*l")
            book.rating = rating2
            book.read = true
        end
    end
    binser.writeFile("spirou_and_fantasio.dat", books)
end

local function add_book(books)
    local n_number = books[#books].number + 1
    print("Enter name")
    local book_name = io.read()
    local n_year = tonumber(os.date("%Y"))
    table.insert(books, { number = n_number, name = book_name, read = false, year = n_year })
    binser.writeFile("spirou_and_fantasio.dat", books)
end

local function main(books)
    local count = 0
    for index, book in ipairs(books) do
        if book.read == true then
            count = count + 1
        end
    end
    local left = #books - count
    print("Welcome to Spirou and Fantasio library")
    print("Read " .. count .. ", left " .. left)
    print("(1) list all read books")
    print("(2) list all unread books")
    print("(3) search by name")
    print("(4) leaderboard")
    print("(5) mark as read ")
    print("(6) add book")
    local want = io.read("*n")
    io.read("*l")
    if want == 1 then
        print_read_books(books)
    end
    if want == 2 then
        print_unread_books(books)
    end
    if want == 3 then
        search_by_name(books)
    end
    if want == 4 then
        leaderboard(books)
    end
    if want == 5 then
        mark_as_read(books)
    end
    if want == 6 then
        add_book(books)
    end
    main(books)
end


main(spirou_fantasio_books)
