-- Lua language test: tables, metatables, closures, coroutines, and patterns.
local User = {}
User.__index = User

function User.new(id, name, role)
    return setmetatable({ id = id, name = name, role = role }, User)
end

function User:is_privileged()
    return self.role == "admin" or self.role == "editor"
end

local function map(items, transform)
    local result = {}
    for index, item in ipairs(items) do
        result[index] = transform(item)
    end
    return result
end

local users = {
    User.new(1, "Alice", "admin"),
    User.new(2, "Bob", "editor"),
    User.new(3, "Carol", "viewer"),
}

local names = map(users, function(user)
    return user.name:upper()
end)
assert(names[1] == "ALICE")
assert(users[1]:is_privileged())
assert(not users[3]:is_privileged())

local producer = coroutine.create(function()
    for _, user in ipairs(users) do
        coroutine.yield(user.role)
    end
end)
local roles = {}
while coroutine.status(producer) ~= "dead" do
    local ok, role = coroutine.resume(producer)
    if ok and role then
        roles[#roles + 1] = role
    end
end

local email = "alice@example.com"
assert(email:match("^[%w.]+@[%w.]+%.[%a]+$"))
print(table.concat(names, ", ") .. " | roles: " .. table.concat(roles, ", "))
