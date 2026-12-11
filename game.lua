local A = {
[] = ""
[] = ""
}
local X = game:HttpGet("https://vercom.vercel.com/game/use/hub/" ..A[game.PlaceId], "idiotof")

if not X then
    return
else
    pcall(fuction()
         loadstring(X)()
    end)
end