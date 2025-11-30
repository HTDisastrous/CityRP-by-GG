-- City RP by GG: Database Library (Server)

-- Handles MySQL with SQLite fallback
local DB = nil -- Connection handle

function cityrp_DBConnect()
    if CITYRP.Config.DB_Type == "mysql" then
        -- Attempt MySQL (requires mysqloo module)
        if mysqloo then
            DB = mysqloo.connect(CITYRP.Config.DB_Host, CITYRP.Config.DB_User, CITYRP.Config.DB_Pass, CITYRP.Config.DB_Name)
            DB:connect()
            DB.onConnected = function() print("[CityRP] MySQL connected.") end
            DB.onConnectionFailed = function(_, err)
                print("[CityRP] MySQL failed: " .. err .. ". Falling back to SQLite.")
                cityrp_DBConnectSQLite()
            end
        else
            print("[CityRP] MySQL module not found. Falling back to SQLite.")
            cityrp_DBConnectSQLite()
        end
    else
        cityrp_DBConnectSQLite()
    end
end

function cityrp_DBConnectSQLite()
    print("[CityRP] Using SQLite.")
    -- SQLite uses sql.Query directly, no connection object (no require needed in GMod)
end

function cityrp_DBQuery(query, callback)
    if DB and CITYRP.Config.DB_Type == "mysql" then
        local q = DB:query(query)
        q.onSuccess = function(_, data) if callback then callback(data) end end
        q.onError = function(_, err) print("[CityRP] Query error: " .. err) end
        q:start()
    else
        -- SQLite
        local result = sql.Query(query)
        if result == false then  -- Only check and print error if the query actually failed
            local err = sql.LastError()
            if err then
                print("[CityRP] SQLite error: " .. err)
            end
        elseif callback then
            callback(result)
        end
    end
end

print("[CityRP] Database library loaded.")